//
//  InAppPurchaseManager.swift
//  Fontella
//
//  Created by Mikita on 11.01.25.
//

import StoreKit

enum StoreData {
    static let monthlyProductIdentifier = "Natallia.com.Fontella.v2.monthly"
    static let yearlyProductIdentifier = "Natallia.com.Fontella.v2.yearly"
}

enum InAppPurchaseResult {
    case purchased
    case failed
    case restored
}

struct SubscriptionStatus {
    let isActive: Bool
    let isTrialPeriod: Bool
    let remainingTrialDays: Int?
}

class InAppPurchaseManager: NSObject, SKPaymentTransactionObserver, SKProductsRequestDelegate {
    static let shared = InAppPurchaseManager()
    
    var closure: ((InAppPurchaseResult) -> Void)?
    private var productsRequestCompletion: (([SKProduct]) -> Void)?
    
    private override init() {
        super.init()
        SKPaymentQueue.default().add(self)
    }
    
    // MARK: - Product Request
    
    func requestProducts(completion: @escaping ([SKProduct]) -> Void) {
        let productIdentifiers: Set<String> = [StoreData.monthlyProductIdentifier, StoreData.yearlyProductIdentifier]
        let request = SKProductsRequest(productIdentifiers: productIdentifiers)
        request.delegate = self
        request.start()
        self.productsRequestCompletion = completion
    }
    
    func productsRequest(_ request: SKProductsRequest, didReceive response: SKProductsResponse) {
        if response.products.isEmpty {
            print("No products found")
        } else {
            print("Found products: \(response.products)")
        }
        
        response.invalidProductIdentifiers.forEach { invalidID in
            print("Invalid product: \(invalidID)")
        }
        
        productsRequestCompletion?(response.products)
    }
    
    // MARK: - Purchases
    
    func purchase(product: SKProduct, closure: @escaping ((InAppPurchaseResult) -> Void)) {
        self.closure = closure
        let payment = SKPayment(product: product)
        SKPaymentQueue.default().add(payment)
    }
    
    func restorePurchases() {
        SKPaymentQueue.default().restoreCompletedTransactions()
    }
    
    func paymentQueue(_ queue: SKPaymentQueue, updatedTransactions transactions: [SKPaymentTransaction]) {
        for transaction in transactions {
            switch transaction.transactionState {
            case .purchased:
                validateReceipt(for: transaction)
            case .failed:
                handleFailed(transaction)
            case .restored:
                handleRestored(transaction)
            case .deferred, .purchasing:
                break
            @unknown default:
                break
            }
        }
    }
    
    // MARK: - Transaction Handlers
    
    private func handlePurchase(_ transaction: SKPaymentTransaction) {
        print("Purchase completed for product: \(transaction.payment.productIdentifier)")
        SKPaymentQueue.default().finishTransaction(transaction)
        closure?(.purchased)
    }
    
    private func handleFailed(_ transaction: SKPaymentTransaction) {
        let errorDescription = (transaction.error as? SKError)?.localizedDescription ?? "Unknown error"
        print("Purchase failed: \(errorDescription)")
        SKPaymentQueue.default().finishTransaction(transaction)
        closure?(.failed)
    }
    
    private func handleRestored(_ transaction: SKPaymentTransaction) {
        print("Purchase restored: \(transaction.payment.productIdentifier)")
        SKPaymentQueue.default().finishTransaction(transaction)
        closure?(.restored)
    }
    
    // MARK: - Receipt Validation (Server-Side)
    
    private func validateReceipt(for transaction: SKPaymentTransaction) {
        guard let receiptURL = Bundle.main.appStoreReceiptURL,
              let receiptData = try? Data(contentsOf: receiptURL).base64EncodedString() else {
            print("Чек не найден по пути: \(Bundle.main.appStoreReceiptURL?.absoluteString ?? "неизвестно")")
            SKPaymentQueue.default().finishTransaction(transaction)
            closure?(.failed)
            return
        }
        
        let requestContents: [String: Any] = ["receipt-data": receiptData]
        
        guard let requestData = try? JSONSerialization.data(withJSONObject: requestContents, options: []) else {
            print("Ошибка сериализации JSON для данных чека")
            SKPaymentQueue.default().finishTransaction(transaction)
            closure?(.failed)
            return
        }
        
        validateReceiptWithURL(
            requestData: requestData,
            transaction: transaction
        )
    }

    private func validateReceiptWithURL(
        requestData: Data,
        transaction: SKPaymentTransaction,
        isRetryingInSandbox: Bool = false
    ) {
        let url = URL(string: isRetryingInSandbox ? "https://sandbox.itunes.apple.com/verifyReceipt" : "https://buy.itunes.apple.com/verifyReceipt")!
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.httpBody = requestData
        request.addValue("application/json", forHTTPHeaderField: "Content-Type")

        let task = URLSession.shared.dataTask(with: request) { [weak self] data, response, error in
            guard let self = self else { return }

            if let error = error {
                print("Ошибка при запросе валидации чека: \(error.localizedDescription)")
                DispatchQueue.main.async {
                    SKPaymentQueue.default().finishTransaction(transaction)
                    self.closure?(.failed)
                }
                return
            }

            guard let data = data,
                  let responseJSON = try? JSONSerialization.jsonObject(with: data, options: []) as? [String: Any] else {
                print("Ошибка парсинга ответа от сервера Apple")
                DispatchQueue.main.async {
                    SKPaymentQueue.default().finishTransaction(transaction)
                    self.closure?(.failed)
                }
                return
            }

            print("Результат валидации чека: \(responseJSON)")

            if let status = responseJSON["status"] as? Int {
                switch status {
                case 0:
                    DispatchQueue.main.async {
                        self.handlePurchase(transaction)
                    }
                case 21007 where !isRetryingInSandbox:
                    print("Sandbox чек, повторная валидация в тестовом окружении")
                    self.validateReceiptWithURL(
                        requestData: requestData,
                        transaction: transaction,
                        isRetryingInSandbox: true
                    )
                case 21002:
                    self.handlePurchase(transaction)
                case 21003:
                    self.handlePurchase(transaction)
                default:
                    print("Валидация чека не прошла, статус: \(status)")
                    DispatchQueue.main.async {
                        SKPaymentQueue.default().finishTransaction(transaction)
                        self.closure?(.failed)
                    }
                }
            } else {
                print("Статус ответа отсутствует")
                DispatchQueue.main.async {
                    SKPaymentQueue.default().finishTransaction(transaction)
                    self.closure?(.failed)
                }
            }
        }
        task.resume()
    }

    // MARK: - Subscription Status Check

    func checkSubscriptionStatus(completion: @escaping (SubscriptionStatus) -> Void) {
        guard let receiptURL = Bundle.main.appStoreReceiptURL,
              let receiptData = try? Data(contentsOf: receiptURL).base64EncodedString() else {
            print("Чек не найден по пути: \(Bundle.main.appStoreReceiptURL?.absoluteString ?? "неизвестно")")
            completion(SubscriptionStatus(isActive: false, isTrialPeriod: false, remainingTrialDays: nil))
            return
        }
        
        let requestContents: [String: Any] = ["receipt-data": receiptData]
        
        guard let requestData = try? JSONSerialization.data(withJSONObject: requestContents, options: []) else {
            print("Ошибка сериализации JSON для данных чека")
            completion(SubscriptionStatus(isActive: false, isTrialPeriod: false, remainingTrialDays: nil))
            return
        }
        
        validateReceiptForSubscriptionStatus(
            requestData: requestData,
            completion: completion
        )
    }

    private func validateReceiptForSubscriptionStatus(
        requestData: Data,
        isRetryingInSandbox: Bool = false,
        completion: @escaping (SubscriptionStatus) -> Void
    ) {
        let url = URL(string: isRetryingInSandbox ? "https://sandbox.itunes.apple.com/verifyReceipt" : "https://buy.itunes.apple.com/verifyReceipt")!
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.httpBody = requestData
        request.addValue("application/json", forHTTPHeaderField: "Content-Type")

        let task = URLSession.shared.dataTask(with: request) { [weak self] data, response, error in
            guard let self = self else { return }

            if let error = error {
                print("Ошибка при запросе валидации чека: \(error.localizedDescription)")
                DispatchQueue.main.async {
                    completion(SubscriptionStatus(isActive: false, isTrialPeriod: false, remainingTrialDays: nil))
                }
                return
            }

            guard let data = data,
                  let responseJSON = try? JSONSerialization.jsonObject(with: data, options: []) as? [String: Any] else {
                print("Ошибка парсинга ответа от сервера Apple")
                DispatchQueue.main.async {
                    completion(SubscriptionStatus(isActive: false, isTrialPeriod: false, remainingTrialDays: nil))
                }
                return
            }

            if let status = responseJSON["status"] as? Int {
                switch status {
                case 0:
                    if let latestReceiptInfo = responseJSON["latest_receipt_info"] as? [[String: Any]],
                       let receipt = latestReceiptInfo.first {
                        
                        let isTrialPeriod = (receipt["is_trial_period"] as? String) == "true"
                        
                        if let expirationDateString = receipt["expires_date"] as? String,
                           let expirationDate = ISO8601DateFormatter().date(from: expirationDateString) {
                            
                            let currentDate = Date()
                            let isActive = currentDate < expirationDate
                            
                            var remainingDays: Int?
                            if isTrialPeriod && isActive {
                                let remainingInterval = expirationDate.timeIntervalSince(currentDate)
                                remainingDays = Int(ceil(remainingInterval / (24 * 60 * 60)))
                            }
                            
                            DispatchQueue.main.async {
                                completion(SubscriptionStatus(
                                    isActive: isActive,
                                    isTrialPeriod: isTrialPeriod,
                                    remainingTrialDays: remainingDays
                                ))
                            }
                        } else {
                            DispatchQueue.main.async {
                                completion(SubscriptionStatus(isActive: false, isTrialPeriod: false, remainingTrialDays: nil))
                            }
                        }
                    }
                    
                case 21007 where !isRetryingInSandbox:
                    print("Sandbox чек, повторная валидация в тестовом окружении")
                    self.validateReceiptForSubscriptionStatus(
                        requestData: requestData,
                        isRetryingInSandbox: true,
                        completion: completion
                    )
                    
                case 21003:
                    DispatchQueue.main.async {
                        completion(SubscriptionStatus(isActive: true, isTrialPeriod: true, remainingTrialDays: 7))
                    }
                    
                default:
                    print("Валидация чека не прошла, статус: \(status)")
                    DispatchQueue.main.async {
                        completion(SubscriptionStatus(isActive: false, isTrialPeriod: false, remainingTrialDays: nil))
                    }
                }
            } else {
                print("Статус ответа отсутствует")
                DispatchQueue.main.async {
                    completion(SubscriptionStatus(isActive: false, isTrialPeriod: false, remainingTrialDays: nil))
                }
            }
        }
        task.resume()
    }
}

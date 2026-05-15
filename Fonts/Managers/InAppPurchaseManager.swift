//
//  InAppPurchaseManager.swift
//  Fontella
//
//  Created by Mikita on 11.01.25.
//

import StoreKit
import ApphudSDK

enum StoreData {
    static let weeklyProductIdentifier = "Natallia.com.Fontella.v2.weekly"
//    static let monthlyProductIdentifier = "Natallia.com.Fontella.v2.monthly"
//    static let yearlyProductIdentifier = "Natallia.com.Fontella.v2.yearly"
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

class InAppPurchaseManager: NSObject {
    static let shared = InAppPurchaseManager()
    
    var closure: ((InAppPurchaseResult) -> Void)?
    var products: [ApphudProduct] = []
    
    var hasActiveSubscription: Bool {
        Apphud.hasActiveSubscription()
    }
    
    private override init() {
        super.init()
        // Apphud уже настроен в AppDelegate, инициализируем и загружаем продукты
        fetchProducts()
    }
    
    // Предварительная загрузка продуктов при инициализации
    private func fetchProducts() {
        Task {
            // Получаем placements с ожиданием загрузки SKProducts
            let placements = await Apphud.placements(maxAttempts: 3)
            if let placement = placements.first, let paywall = placement.paywall, !paywall.products.isEmpty {
                self.products = paywall.products
                print("Продукты загружены: \(self.products.map { $0.productId })")

            } else {
                print("Нет доступных продуктов или paywall")
                self.products = []
            }
        }
    }
    
    // MARK: - Product Request
    func getProducts() -> [ApphudProduct] {
        return products
    }
    
    // MARK: - Purchases
    func purchase(productId: String, closure: @escaping (InAppPurchaseResult) -> Void) {
        self.closure = closure
        
        guard let product = products.first(where: { $0.productId == productId }) else {
            print("Продукт \(productId) не найден")
           
            closure(.failed)
            return
        }
        
        Task { @MainActor in
            Apphud.purchase(product, callback: { result in
                if let error = result.error {
                    print("Ошибка покупки: \(error.localizedDescription)")
         
                    closure(.failed)
                    return
                }
                
                if result.transaction != nil {

                    closure(.purchased)
                } else {
                    
                    print("Покупка отменена или не завершена")
                    closure(.failed)
                }
            })
        }
    }
    
    func restorePurchases(closure: @escaping (InAppPurchaseResult) -> Void) {
        Task { @MainActor in
            let error = await Apphud.restorePurchases()
            if let error = error {
               
                closure(.failed)
                return
            }
            
            if hasActiveSubscription || (Apphud.subscriptions()?.isEmpty == false) {
               
                closure(.restored)
            } else {
                
                closure(.failed)
            }
        }
    }
}

// Обновление статуса подписки
extension InAppPurchaseManager {
    func apphudDidUpdateUserInfo(_ userInfo: ApphudUser) { }
}

extension SKProduct {
    func localizedPrice() -> String? {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.locale = self.priceLocale
        return formatter.string(from: self.price)
    }
}

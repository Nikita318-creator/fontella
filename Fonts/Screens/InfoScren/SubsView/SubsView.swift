//
//  SubsView.swift
//  Fontella
//
//  Created by Mikita on 11.01.25.
//

import UIKit
import SnapKit
import StoreKit

class SubsView: UIView {

    // MARK: - UI Elements
    private(set) var scrollView = UIScrollView()
    private let contentView = UIView()
    private let iconImageView = UIImageView()
    private let descriptionLabel = UILabel()
    private let monthlyButton = UIButton()
    private let yearlyButton = UIButton()
    private let continueButton = UIButton()
    private let separatorLabel = UILabel()

    private let monthlyCheckmarkButton = UIButton()  // Кнопка чекмарка для месячной подписки
    private let yearlyCheckmarkButton = UIButton()   // Кнопка чекмарка для годовой подписки
    private let closeButton = UIButton()  // Кнопка крестик для закрытия
    
    private var isMonthlySelected = false  // Статус для месячной подписки
    private var isYearlySelected = false   // Статус для годовой подписки
    private var scProduct: [SKProduct] = []

    // MARK: - Initializer
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupViews()
        setupConstraints()
        yearlyCheckmarkTapped()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupViews()
        setupConstraints()
    }
    
    // MARK: - Setup Views
    private func setupViews() {
        getproducts()
        backgroundColor = .black
        
        // Setup ScrollView
        scrollView.showsVerticalScrollIndicator = false
        scrollView.alwaysBounceVertical = true
        addSubview(scrollView)
        scrollView.addSubview(contentView)
        
        // Icon Image
        iconImageView.image = UIImage(named: "subs") // Пример иконки
        iconImageView.contentMode = .scaleAspectFill
        contentView.addSubview(iconImageView)
        
        // Close Button (крестик сверху)
        closeButton.setImage(UIImage(systemName: "xmark.circle"), for: .normal)  // Используем стандартный системный крестик
        closeButton.tintColor = .gray
        closeButton.addTarget(self, action: #selector(closeButtonTapped), for: .touchUpInside)
        addSubview(closeButton)
        
        // Description Label
        descriptionLabel.text = "- Unlimited exclusive fonts\n- Unlimited sharing access"
        descriptionLabel.textColor = UIColor(red: 193/255, green: 166/255, blue: 69/255, alpha: 1.0)

        descriptionLabel.textAlignment = .center
        descriptionLabel.numberOfLines = 0
        contentView.addSubview(descriptionLabel)
        
        // Monthly Button
        let monthlyText = "Subs.Plan.Monthly1".localized() + "39.99$" + "Subs.Plan.Monthly2".localized()
        monthlyButton.setTitle(monthlyText, for: .normal)
        monthlyButton.setTitleColor(.white, for: .normal)
        monthlyButton.titleLabel?.numberOfLines = 3
        monthlyButton.titleLabel?.textAlignment = .center
        monthlyButton.contentEdgeInsets = UIEdgeInsets(top: 20, left: 8, bottom: 20, right: 8)
        monthlyButton.layer.borderWidth = 3
        monthlyButton.layer.borderColor = UIColor.systemGray.cgColor
        monthlyButton.layer.cornerRadius = 30
        monthlyButton.addTarget(self, action: #selector(monthlyCheckmarkTapped), for: .touchUpInside)
        contentView.addSubview(monthlyButton)
        
        // Yearly Button
        let yearlyText = "Subs.Plan.Yearly1".localized() + "4.99$" + "Subs.Plan.Yearly2".localized()
        yearlyButton.setTitle(yearlyText, for: .normal)
        yearlyButton.setTitleColor(.white, for: .normal)
        yearlyButton.titleLabel?.numberOfLines = 3
        yearlyButton.titleLabel?.textAlignment = .center
        yearlyButton.contentEdgeInsets = UIEdgeInsets(top: 20, left: 8, bottom: 20, right: 8)
        yearlyButton.layer.borderWidth = 3
        yearlyButton.layer.borderColor = UIColor.systemGray.cgColor
        yearlyButton.layer.cornerRadius = 30
        yearlyButton.addTarget(self, action: #selector(yearlyCheckmarkTapped), for: .touchUpInside)
        contentView.addSubview(yearlyButton)
        
        descriptionLabel.font = UIFont(name: "AvenirNext-Bold", size: 22) ?? UIFont.systemFont(ofSize: 20)
        separatorLabel.font = UIFont(name: "AvenirNext-Bold", size: 28) ?? UIFont.systemFont(ofSize: 28)
        monthlyButton.titleLabel?.font = UIFont(name: "AvenirNext-Bold", size: 20) ?? UIFont.systemFont(ofSize: 16)
        yearlyButton.titleLabel?.font = UIFont(name: "AvenirNext-Bold", size: 20) ?? UIFont.systemFont(ofSize: 16)
        continueButton.titleLabel?.font = UIFont(name: "AvenirNext-Bold", size: 22) ?? UIFont.systemFont(ofSize: 16)
        
        // Monthly Checkmark Button
        setupCheckmarkButton(monthlyCheckmarkButton)
        monthlyCheckmarkButton.addTarget(self, action: #selector(monthlyCheckmarkTapped), for: .touchUpInside)
        contentView.addSubview(monthlyCheckmarkButton)
        
        // Yearly Checkmark Button
        setupCheckmarkButton(yearlyCheckmarkButton)
        yearlyCheckmarkButton.addTarget(self, action: #selector(yearlyCheckmarkTapped), for: .touchUpInside)
        contentView.addSubview(yearlyCheckmarkButton)
        
        // Continue Button
        continueButton.setTitle("Continue".localized(), for: .normal)
        continueButton.backgroundColor = UIColor(red: 193/255, green: 166/255, blue: 69/255, alpha: 1.0)
        continueButton.setTitleColor(.white, for: .normal)
        continueButton.layer.cornerRadius = 25
        continueButton.addTarget(self, action: #selector(continueTapped), for: .touchUpInside)
        contentView.addSubview(continueButton)
        
        separatorLabel.text = "Subs.Plan.Savingtext".localized()
        separatorLabel.textColor = .black
        
        separatorLabel.layer.shadowColor = UIColor(red: 141/255, green: 84/255, blue: 167/255, alpha: 1.0).cgColor
        separatorLabel.layer.shadowOffset = CGSize(width: 2, height: 2)
        separatorLabel.layer.shadowOpacity = 1
        separatorLabel.layer.shadowRadius = 2
        
        separatorLabel.textAlignment = .center
        contentView.addSubview(separatorLabel)
    }
    
    // MARK: - Setup Checkmark Button
    private func setupCheckmarkButton(_ button: UIButton) {
        button.layer.cornerRadius = 15 // Делаем кнопку круглой
        button.layer.borderWidth = 3
        button.layer.borderColor = UIColor.systemGray.cgColor
        button.backgroundColor = .clear
    }
    
    // MARK: - Setup Constraints
    private func setupConstraints() {
        iconImageView.clipsToBounds = true
        
        scrollView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        
        contentView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
            make.width.equalToSuperview()
            // Allow content to be taller than the view
            make.height.greaterThanOrEqualToSuperview()
        }

        if isCurrentDeviceiPad() {
            descriptionLabel.font = UIFont(name: "AvenirNext-Bold", size: 40) ?? UIFont.systemFont(ofSize: 20)
            separatorLabel.font = UIFont(name: "AvenirNext-Bold", size: 48) ?? UIFont.systemFont(ofSize: 28)
            monthlyButton.titleLabel?.font = UIFont(name: "AvenirNext-Bold", size: 36) ?? UIFont.systemFont(ofSize: 16)
            yearlyButton.titleLabel?.font = UIFont(name: "AvenirNext-Bold", size: 36) ?? UIFont.systemFont(ofSize: 16)
            continueButton.titleLabel?.font = UIFont(name: "AvenirNext-Bold", size: 36) ?? UIFont.systemFont(ofSize: 16)
            
            closeButton.snp.makeConstraints { make in
                make.top.equalToSuperview().offset(40)
                make.right.equalToSuperview().offset(-20)
                make.width.height.equalTo(40)
            }
            
            iconImageView.snp.makeConstraints { make in
                make.top.equalToSuperview().inset(40)
                make.leading.width.equalToSuperview()
                make.height.equalTo(UIScreen.main.bounds.height / 3)
            }
            
            descriptionLabel.snp.makeConstraints { make in
                make.top.equalTo(iconImageView.snp.bottom).offset(20)
                make.left.equalToSuperview().offset(16)
                make.right.equalToSuperview().offset(-16)
                make.height.equalTo(200)
            }
            
            monthlyButton.snp.makeConstraints { make in
                make.top.equalTo(descriptionLabel.snp.bottom).offset(20)
                make.left.equalToSuperview().offset(60)
                make.right.equalToSuperview().offset(-30)
                make.height.equalTo(120)
            }
            
            monthlyCheckmarkButton.snp.makeConstraints { make in
                make.centerY.equalTo(monthlyButton)
                make.right.equalTo(monthlyButton.snp.left).offset(-10)
                make.width.height.equalTo(40)
            }
            
            separatorLabel.snp.makeConstraints { make in
                make.top.equalTo(monthlyButton.snp.bottom).offset(20)
                make.centerX.equalToSuperview()
                make.height.equalTo(100)
            }
            
            yearlyButton.snp.makeConstraints { make in
                make.top.equalTo(separatorLabel.snp.bottom).offset(10)
                make.left.equalToSuperview().offset(60)
                make.right.equalToSuperview().offset(-30)
                make.height.equalTo(120)
            }
            
            yearlyCheckmarkButton.snp.makeConstraints { make in
                make.centerY.equalTo(yearlyButton)
                make.right.equalTo(yearlyButton.snp.left).offset(-10)
                make.width.height.equalTo(40)
            }
            
            continueButton.snp.makeConstraints { make in
                make.top.equalTo(yearlyButton.snp.bottom).offset(60)
                make.left.equalToSuperview().offset(30)
                make.right.equalToSuperview().offset(-30)
                make.height.equalTo(70)
                make.bottom.equalToSuperview().offset(-20)
            }
        } else {
            closeButton.snp.makeConstraints { make in
                make.top.equalToSuperview().offset(40)
                make.right.equalToSuperview().offset(-20)
                make.width.height.equalTo(40)
            }
            
            iconImageView.snp.makeConstraints { make in
                make.top.equalToSuperview()
                make.leading.width.equalToSuperview()
                make.height.equalTo(UIScreen.main.bounds.height / 3)
            }
            
            descriptionLabel.snp.makeConstraints { make in
                make.top.equalTo(iconImageView.snp.bottom).offset(20)
                make.left.equalToSuperview().offset(16)
                make.right.equalToSuperview().offset(-16)
                make.height.equalTo(80)
            }
            
            monthlyButton.snp.makeConstraints { make in
                make.top.equalTo(descriptionLabel.snp.bottom).offset(20)
                make.left.equalToSuperview().offset(60)
                make.right.equalToSuperview().offset(-30)
                make.height.equalTo(100)
            }
            
            monthlyCheckmarkButton.snp.makeConstraints { make in
                make.centerY.equalTo(monthlyButton)
                make.right.equalTo(monthlyButton.snp.left).offset(-10)
                make.width.height.equalTo(30)
            }
            
            separatorLabel.snp.makeConstraints { make in
                make.top.equalTo(monthlyButton.snp.bottom).offset(20)
                make.centerX.equalToSuperview()
                make.height.equalTo(40)
            }
            
            yearlyButton.snp.makeConstraints { make in
                make.top.equalTo(separatorLabel.snp.bottom).offset(10)
                make.left.equalToSuperview().offset(60)
                make.right.equalToSuperview().offset(-30)
                make.height.equalTo(100)
            }
            
            yearlyCheckmarkButton.snp.makeConstraints { make in
                make.centerY.equalTo(yearlyButton)
                make.right.equalTo(yearlyButton.snp.left).offset(-10)
                make.width.height.equalTo(30)
            }
            
            continueButton.snp.makeConstraints { make in
                make.top.equalTo(yearlyButton.snp.bottom).offset(50)
                make.left.equalToSuperview().offset(30)
                make.right.equalToSuperview().offset(-30)
                make.height.equalTo(50)
                make.bottom.equalToSuperview().offset(-20)
            }
        }
    }
    
    // MARK: - Close Button Action
    @objc private func closeButtonTapped() {
        removeFromSuperview()
    }
    
    // MARK: - Button Actions
    @objc private func monthlyCheckmarkTapped() {
        SubsManager.shared.isYearlyPlan = false

        // При нажатии на чекмарку для месячной подписки
        isMonthlySelected = !isMonthlySelected // Переключаем состояние
        isYearlySelected = !isMonthlySelected
        updateCheckmarkState()
    }
    
    @objc private func yearlyCheckmarkTapped() {
        SubsManager.shared.isYearlyPlan = true
        
        // При нажатии на чекмарку для годовой подписки
        isYearlySelected = !isYearlySelected // Переключаем состояние
        isMonthlySelected = !isYearlySelected // Переключаем состояние
        updateCheckmarkState()
    }
    
    @objc private func continueTapped() {
        purchaseSubsInAppStore(
            productIdentifier: SubsManager.shared.isYearlyPlan ? StoreData.yearlyProductIdentifier : StoreData.monthlyProductIdentifier
        )
    }
    
    // MARK: - Update Checkmark State
    private func updateCheckmarkState() {
        // Обновляем состояние чекмарков в зависимости от выбора
        if isMonthlySelected {
            monthlyCheckmarkButton.backgroundColor = UIColor(red: 193/255, green: 166/255, blue: 69/255, alpha: 1.0) // Закрашиваем круг для месячной подписки
            yearlyCheckmarkButton.backgroundColor = .clear
            monthlyButton.layer.borderColor = UIColor(red: 193/255, green: 166/255, blue: 69/255, alpha: 1.0).cgColor
            yearlyButton.layer.borderColor = UIColor.systemGray.cgColor
        } else {
            monthlyCheckmarkButton.backgroundColor = .clear // Оставляем круг пустым
            yearlyCheckmarkButton.backgroundColor = UIColor(red: 193/255, green: 166/255, blue: 69/255, alpha: 1.0)
            monthlyButton.layer.borderColor = UIColor.systemGray.cgColor
            yearlyButton.layer.borderColor = UIColor(red: 193/255, green: 166/255, blue: 69/255, alpha: 1.0).cgColor
        }
        
        if isYearlySelected {
            yearlyCheckmarkButton.backgroundColor = UIColor(red: 193/255, green: 166/255, blue: 69/255, alpha: 1.0) // Закрашиваем круг для годовой подписки
            monthlyCheckmarkButton.backgroundColor = .clear
            monthlyButton.layer.borderColor = UIColor.systemGray.cgColor
            yearlyButton.layer.borderColor = UIColor(red: 193/255, green: 166/255, blue: 69/255, alpha: 1.0).cgColor
        } else {
            yearlyCheckmarkButton.backgroundColor = .clear // Оставляем круг пустым
            monthlyCheckmarkButton.backgroundColor = UIColor(red: 193/255, green: 166/255, blue: 69/255, alpha: 1.0)
            monthlyButton.layer.borderColor = UIColor(red: 193/255, green: 166/255, blue: 69/255, alpha: 1.0).cgColor
            yearlyButton.layer.borderColor = UIColor.systemGray.cgColor
        }
    }
    
    private func purchaseSubsInAppStore(productIdentifier: String) { // TODO: month or year?
        removeFromSuperview()
        if let product = scProduct.first(where: { $0.productIdentifier == productIdentifier }) {
            InAppPurchaseManager.shared.purchase(product: product) { [weak self] result in
                DispatchQueue.main.async {
                    switch result {
                    case .failed:
                        print("faild")
                        self?.removeFromSuperview()
                    case .purchased:
                        SubsManager.shared.saveSubscriptionStatus(isSubscribed: true)
                        self?.removeFromSuperview()
                    case .restored:
                        SubsManager.shared.saveSubscriptionStatus(isSubscribed: true)
                        self?.removeFromSuperview()
                    }
                }
            }
        }
    }
    
    private func getproducts() {
        InAppPurchaseManager.shared.requestProducts { [weak self] products in
            self?.scProduct = products
            if let product = products.first(where: { $0.productIdentifier == StoreData.yearlyProductIdentifier }) {
                let formatter = NumberFormatter()
                formatter.numberStyle = .currency
                formatter.locale = product.priceLocale
                let priceString = formatter.string(from: product.price) ?? "N/A"
                
                DispatchQueue.main.async {
                    self?.yearlyButton.setTitle("Subs.Plan.Yearly1".localized() + priceString + "Subs.Plan.Yearly2".localized(), for: .normal)
                }
            }
            
            if let product = products.first(where: { $0.productIdentifier == StoreData.monthlyProductIdentifier }) {
                let formatter = NumberFormatter()
                formatter.numberStyle = .currency
                formatter.locale = product.priceLocale
                let priceString = formatter.string(from: product.price) ?? "N/A"
                
                DispatchQueue.main.async {
                    self?.monthlyButton.setTitle("Subs.Plan.Monthly1".localized() + priceString + "Subs.Plan.Monthly2".localized(), for: .normal)
                }
            }
        }
    }
}

extension UIScrollView {
    func scrollToBottom(animated: Bool = true) {
        layoutIfNeeded()
        let bottomOffset = CGPoint(x: 0, y: max(100, contentSize.height - bounds.height + contentInset.bottom))
        setContentOffset(bottomOffset, animated: animated)
    }
}

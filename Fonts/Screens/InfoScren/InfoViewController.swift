//
//  InfoViewController.swift
//  Fonts
//
//  Created by Mikita on 9.01.25.
//

import UIKit
import SnapKit
import StoreKit

// TODO: - покупки выпиливаем из первого релиза
class InfoViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {
    
    enum Const {
        static let userAgreementUrl = "https://sites.google.com/view/mikauseragrements"
        static let privacyPolicyUrl = "https://sites.google.com/view/mikaprivacypolic"
        static let contactUsUrl = "mailto:uvarovn771@gmail.com"
        static let myStoreUrl = "https://apps.apple.com/app/id6740425648"
    }
    
    private let tableView = UITableView()
    private var instructionImageView: UIImageView?  // Новая картинка для инструкции
    private let iconImageView = UIImageView(image: UIImage(named: "settings"))
    private var proImageView = UIImageView(image: UIImage(named: "pro"))
    private let subsView = SubsView()
    
    // Заголовки секций
    private let sectionHeaders = [
        "Info.FirstSection".localized(),
        "Info.SecondSection".localized(),
        "Info.ThirdSection".localized()
    ]

    // Данные для секций
    private let firstSectionItems = [
        (SubsManager.shared.getSubscriptionStatus() ? "Info.LicensePayment.Manage".localized() : "Info.LicensePayment".localized()),
        "Info.RestorePurchases".localized()
//        "Info.DataBackup".localized(),
//        "Info.EnterPromoCode".localized()
    ]

    private let secondSectionItems = [
        "Info.UserAgreement".localized(),
        "Info.PrivacyPolicy".localized(),
        "Info.HelpInstructionsTraining".localized(),
        "Info.ContactInfo".localized()
    ]

    private let thirdSectionItems = [
        "Info.Rate".localized(),
        "Info.InviteFriends".localized()
    ]

    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupTableView()
        NotificationCenter.default.addObserver(self, selector: #selector(subscriptionStatusChanged(_:)), name: .subscriptionStatusChanged, object: nil)
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        
        tableView.reloadData()

    }
    
    private func setupTableView() {
        view.backgroundColor = .black

        tableView.delegate = self
        tableView.dataSource = self
        tableView.showsVerticalScrollIndicator = false
        
        // Регистрируем ячейки
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
        
        // Добавляем таблицу на экран
        view.addSubview(tableView)
        
        // С использованием SnapKit делаем таблицу на весь экран
        tableView.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide.snp.top)
            make.left.right.bottom.equalTo(view.safeAreaLayoutGuide)
        }
        
        // Регистрация заголовка таблицы
        tableView.tableHeaderView = createTableHeader()
        
        // Добавление пустого пространства внизу таблицы
        let footerView = UIView()
        footerView.backgroundColor = .clear
        footerView.frame.size.height = 200 // Высота для пустого пространства
        tableView.tableFooterView = footerView
        
        // Добавляем лейбл с номером версии и билда в нижнюю часть таблицы
        let versionLabel = UILabel()
        versionLabel.textAlignment = .center
        versionLabel.textColor = .gray
        versionLabel.font = UIFont.systemFont(ofSize: 14)
        
        // Получаем номер версии и билд из `Bundle`
        if let version = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String,
           let build = Bundle.main.infoDictionary?["CFBundleVersion"] as? String {
            versionLabel.text = "Version \(version) (\(build))"
        }
        
        footerView.addSubview(versionLabel)
        
        // Используем SnapKit для установки ограничений
        versionLabel.snp.makeConstraints { make in
            make.centerX.equalTo(footerView.snp.centerX)
            make.bottom.equalTo(footerView.snp.bottom).offset(-20) // Расстояние от низа
        }
    }
    
    // Создаем заголовок таблицы
    private func createTableHeader() -> UIView {
        let headerView = UIView()
        
        // Добавим заголовок
        let titleLabel = UILabel()
        titleLabel.text = "Tabbar.Info".localized()
        titleLabel.font = UIFont.boldSystemFont(ofSize: 24)
        titleLabel.textAlignment = .center
        headerView.addSubview(titleLabel)
        
        // Используем SnapKit для расположения заголовка
        titleLabel.snp.makeConstraints { make in
            make.top.equalTo(headerView.snp.top).offset(20)
            make.left.equalTo(headerView.snp.left).offset(20)
            make.right.equalTo(headerView.snp.right).offset(-20)
        }
        
        // Добавим иконку
        iconImageView.contentMode = .scaleAspectFill
        headerView.addSubview(iconImageView)
        iconImageView.layer.cornerRadius = 15
        iconImageView.clipsToBounds = true
        iconImageView.layer.masksToBounds = true

        // Установим иконку высотой 300 пикселей и шириной на весь экран
        iconImageView.snp.makeConstraints { make in
            make.top.equalTo(titleLabel.snp.bottom).offset(20)
            make.left.equalTo(headerView.snp.left)
            make.right.equalTo(headerView.snp.right)
            make.height.equalTo(300)
        }
        iconImageView.addSubview(proImageView)
        proImageView.contentMode = .scaleAspectFit
        proImageView.isHidden = true
        showProIcon(isSubscribed: SubsManager.shared.getSubscriptionStatus())
        
        // Возвращаем заголовок
        headerView.frame.size.height = 350 // Общая высота для заголовка + иконки
        
        return headerView
    }
    
    @objc func subscriptionStatusChanged(_ notification: Notification) {
        if let userInfo = notification.userInfo,
           let isSubscribed = userInfo["isSubscribed"] as? Bool {
            showProIcon(isSubscribed: isSubscribed)
        }
    }
    
    func showProIcon(isSubscribed: Bool) {
        if isSubscribed {
            // Проверим, если proImageView ещё нет — создаём и добавляем
            proImageView.isHidden = false
            
            // Размещаем новый ImageView в правом верхнем углу
            proImageView.snp.makeConstraints { make in
                make.top.equalTo(iconImageView.snp.top)
                make.trailing.equalTo(iconImageView.snp.trailing)
                make.width.equalTo(150)  // Укажи нужный размер
                make.height.equalTo(100)  // Укажи нужный размер
            }
        } else {
            proImageView.isHidden = true
        }
    }
    
    // MARK: - UITableViewDataSource
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 3
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        switch section {
        case 0:
            return firstSectionItems.count
        case 1:
            return secondSectionItems.count
        case 2:
            return thirdSectionItems.count
        default:
            return 0
        }
    }
    
    func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        switch section {
        case 0:
            return sectionHeaders[0]
        case 1:
            return sectionHeaders[1]
        case 2:
            return sectionHeaders[2]
        default:
            return nil
        }
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        
        // Настроим ячейку в зависимости от секции
        switch indexPath.section {
        case 0:
            cell.textLabel?.text = firstSectionItems[indexPath.row]

            guard indexPath.row == 0 else { break }
            
            if SubsManager.shared.remainingTrialDays > 0 {
                let mainText = firstSectionItems[indexPath.row]
                let attributedText = NSMutableAttributedString(string: mainText)
                attributedText.append(
                    NSAttributedString(
                        string: "\t(" + "\(SubsManager.shared.remainingTrialDays) " + "FreeTrial.daysLeft".localized() + ")",
                        attributes: [.font: UIFont.italicSystemFont(ofSize: 14)]
                    )
                )
                cell.textLabel?.attributedText = attributedText
            }
            
            InAppPurchaseManager.shared.checkSubscriptionStatus { [weak self] result in
                guard let self else { return }
                
                if SubsManager.shared.remainingTrialDays != (result.remainingTrialDays ?? 0) {
                    SubsManager.shared.remainingTrialDays = result.remainingTrialDays ?? 0
                    self.tableView.reloadData()
                }

//                if result.isActive && result.isTrialPeriod && (result.remainingTrialDays ?? 0) > 0 {
//                    let mainText = firstSectionItems[indexPath.row]
//                    let attributedText = NSMutableAttributedString(string: mainText)
//                    attributedText.append(
//                        NSAttributedString(
//                            string: "\t(" + "\(SubsManager.shared.remainingTrialDays) " + "FreeTrial.daysLeft".localized() + ")",
//                            attributes: [.font: UIFont.italicSystemFont(ofSize: 14)]
//                        )
//                    )
//                    cell.textLabel?.attributedText = attributedText
//                }
            }
        case 1:
            cell.textLabel?.text = secondSectionItems[indexPath.row]
        case 2:
            cell.textLabel?.text = thirdSectionItems[indexPath.row]
        default:
            break
        }
        
        cell.textLabel?.font = UIFont.systemFont(ofSize: 18)
        
        return cell
    }
    
    // MARK: - UITableViewDelegate
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        
        switch indexPath.section {
        case 0:
            // Обработать нажатие для первой секции
            handleFirstSectionAction(indexPath.row)
        case 1:
            // Обработать нажатие для второй секции
            handleSecondSectionAction(indexPath.row)
        case 2:
            // Обработать нажатие для третьей секции
            handleThirdSectionAction(indexPath.row)
        default:
            break
        }
    }
    
    // Обработка действий первой секции
    private func handleFirstSectionAction(_ index: Int) {
        switch index {
        case 0:
            view.addSubview(subsView)
            
            // Размещаем её за пределами экрана, чтобы она могла появиться
            subsView.snp.makeConstraints { make in
                make.edges.equalToSuperview()  // Размер картинки
            }
            
            // Изначальное положение картинки - выше экрана, чтобы она могла выпрыгнуть
            subsView.transform = CGAffineTransform(translationX: 0, y: -UIScreen.main.bounds.height)
            
            // Анимация появления с выпрыгиванием и отскоком
            UIView.animate(withDuration: 1.0, delay: 0, usingSpringWithDamping: 0.7, initialSpringVelocity: 1.0, options: .curveEaseInOut, animations: {
                self.subsView.transform = .identity  // Снимаем трансформацию, чтобы она вернулась в исходное положение
            }, completion: { [weak self] _ in
                self?.subsView.scrollView.scrollToBottom()
            })
        case 1:
            InAppPurchaseManager.shared.closure = { [weak self] result in
                DispatchQueue.main.async {
                    switch result {
                    case .failed:
                        print("faild")
                    case .purchased:
                        SubsManager.shared.saveSubscriptionStatus(isSubscribed: true)
                    case .restored:
                        SubsManager.shared.saveSubscriptionStatus(isSubscribed: true)
                    }
                }
            }
            InAppPurchaseManager.shared.restorePurchases()
        case 2:
            print("Data Backup tapped")
        case 3:
            print("Enter Promo Code tapped")
        default:
            break
        }
    }
    
    // Обработка действий второй секции
    private func handleSecondSectionAction(_ index: Int) {
        switch index {
        case 0:
            if let emailURL = URL(string: Const.userAgreementUrl) {
                if UIApplication.shared.canOpenURL(emailURL) {
                    UIApplication.shared.open(emailURL)
                }
            }
        case 1:
            if let emailURL = URL(string: Const.privacyPolicyUrl) {
                if UIApplication.shared.canOpenURL(emailURL) {
                    UIApplication.shared.open(emailURL)
                }
            }
        case 2:
            handleHelpTap()
        case 3:
            if let emailURL = URL(string: Const.contactUsUrl) {
                if UIApplication.shared.canOpenURL(emailURL) {
                    UIApplication.shared.open(emailURL)
                }
            }
        default:
            break
        }
    }
    
    // Обработка действий третьей секции
    private func handleThirdSectionAction(_ index: Int) {
        switch index {
        case 0:
            if let scene = view.window?.windowScene {
                SKStoreReviewController.requestReview(in: scene)
            }
        case 1:
            if let shareURL = URL(string: Const.myStoreUrl) {
                let activityVC = UIActivityViewController(activityItems: [shareURL], applicationActivities: nil)
                // Для iPad нужно указать источник, иначе может быть ошибка
                if let popoverController = activityVC.popoverPresentationController {
                    popoverController.sourceView = self.view
                    popoverController.sourceRect = CGRect(x: self.view.frame.size.width / 2, y: self.view.frame.size.height / 2, width: 1, height: 1)
                }
                present(activityVC, animated: true, completion: nil)
            }
        default:
            break
        }
    }
    
    private func handleHelpTap() {
        // Создаем image view для инструкции
        if instructionImageView == nil {
            instructionImageView = UIImageView(image: UIImage(named: "help"))  // Загружаем картинку с инструкцией
            instructionImageView?.contentMode = .scaleAspectFill
            instructionImageView?.isUserInteractionEnabled = true
            view.addSubview(instructionImageView!)
            
            // Размещаем её за пределами экрана, чтобы она могла появиться
            instructionImageView?.snp.makeConstraints { make in
                make.edges.equalToSuperview()  // Размер картинки
            }
            
            // Изначальное положение картинки - выше экрана, чтобы она могла выпрыгнуть
            instructionImageView?.transform = CGAffineTransform(translationX: 0, y: -UIScreen.main.bounds.height)
            
            // Анимация появления с выпрыгиванием и отскоком
            UIView.animate(withDuration: 1.0, delay: 0, usingSpringWithDamping: 0.7, initialSpringVelocity: 1.0, options: .curveEaseInOut, animations: {
                self.instructionImageView?.transform = .identity  // Снимаем трансформацию, чтобы она вернулась в исходное положение
            }, completion: { _ in
                // После завершения анимации можно добавить жест на картинку для её удаления
                self.instructionImageView?.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(self.removeInstruction)))
            })
        }
    }

    @objc private func removeInstruction() {
        // Анимация исчезновения с эффектом "отскока" снизу
        UIView.animate(withDuration: 0.5, delay: 0, usingSpringWithDamping: 0.7, initialSpringVelocity: 1.0, options: .curveEaseInOut, animations: {
            self.instructionImageView?.transform = CGAffineTransform(translationX: 0, y: UIScreen.main.bounds.height)  // Сдвигаем картинку вниз
        }, completion: { _ in
            self.instructionImageView?.removeFromSuperview()  // Убираем из супервью
            self.instructionImageView = nil  // Очищаем ссылку
        })
    }
}

//
//  OnboardingMainView.swift
//  Fonts
//
//  Created by Mikita on 11.01.25.
//

import UIKit
import SnapKit

class OnboardingMainView: UIView {
    
    private let greetingLabel = UILabel()
    private let imageView = UIImageView()
    private let descriptionLabel = UILabel()
    private let nextButton = UIButton()
    private let closeButton = UIButton()  // Кнопка крестик для закрытия

    private var currentStep = 0
    private let descriptions = [
        "Onboarding.Message1".localized(),
        "Onboarding.Message2".localized(),
        "Onboarding.Message3".localized(),
        "Onboarding.Message4".localized(),
        "Onboarding.Message5".localized(),
        "Onboarding.Message6".localized(),
        "Onboarding.Message7".localized()
    ]
    private let images = [
        "f",
        "f0",
        "f1",
        "f2",
        "f3",
        "f4",
        "f6"
    ]
    
    var onFinish: (() -> Void)?
    
    func setup() {
        backgroundColor = .black
        closeButton.isHidden = true
        
        // Close Button (крестик сверху)
        closeButton.setImage(UIImage(systemName: "xmark.circle"), for: .normal)  // Используем стандартный системный крестик
        closeButton.tintColor = .white
        closeButton.addTarget(self, action: #selector(closeButtonTapped), for: .touchUpInside)
        
        // Greeting Label
        greetingLabel.text = "Onboarding.Title".localized()
        greetingLabel.font = UIFont(name: "Avenir Next", size: 30) ?? UIFont.boldSystemFont(ofSize: 30)
        greetingLabel.textAlignment = .center
        greetingLabel.numberOfLines = 0
        greetingLabel.adjustsFontSizeToFitWidth = true
        greetingLabel.minimumScaleFactor = 0.5 // Минимальный размер шрифта

        // Черный текст с белой обводкой
        greetingLabel.layer.shadowColor = UIColor.white.cgColor
        greetingLabel.layer.shadowOffset = CGSize(width: 0, height: 0)
        greetingLabel.layer.shadowOpacity = 1
        greetingLabel.layer.shadowRadius = 2
        greetingLabel.textColor = .black

        addSubview(greetingLabel)
        
        // Image View
        imageView.image = UIImage(named: "f")
        imageView.contentMode = .scaleAspectFill
        imageView.layer.borderColor = UIColor.systemGray.withAlphaComponent(0.7).cgColor
        imageView.layer.borderWidth = 8
        imageView.layer.cornerRadius = 25
        imageView.clipsToBounds = true
        addSubview(imageView)
        
        // Description Label
        descriptionLabel.text = descriptions[currentStep]
        descriptionLabel.font =  UIFont(name: "Optima", size: 28) ?? UIFont.boldSystemFont(ofSize: 28)
        descriptionLabel.textAlignment = .center
        descriptionLabel.numberOfLines = 0
        descriptionLabel.adjustsFontSizeToFitWidth = true
        descriptionLabel.minimumScaleFactor = 0.5 // Минимальный размер шрифта
        
        descriptionLabel.layer.shadowColor = UIColor.red.cgColor
        descriptionLabel.layer.shadowOffset = CGSize(width: 0, height: 0)
        descriptionLabel.layer.shadowOpacity = 1
        descriptionLabel.layer.shadowRadius = 2
        descriptionLabel.textColor = .systemGray
        
        addSubview(descriptionLabel)
        
        // Next Button
        nextButton.setTitle("Next".localized(), for: .normal)
        nextButton.titleLabel?.font = UIFont(name: "Futura", size: 24) ?? UIFont.boldSystemFont(ofSize: 24)
        nextButton.setTitleColor(.white, for: .normal)
        nextButton.addTarget(self, action: #selector(nextButtonTapped), for: .touchUpInside)
        nextButton.layer.borderColor = UIColor.white.cgColor
        nextButton.layer.borderWidth = 4
        nextButton.layer.cornerRadius = 25
        nextButton.clipsToBounds = true
        addSubview(nextButton)
        addSubview(closeButton)

        // Layout using SnapKit
        closeButton.snp.makeConstraints { make in
            make.top.equalToSuperview() // Отступ сверху
            make.right.equalToSuperview().offset(-20) // Отступ справа
            make.width.height.equalTo(40) // Размер крестика
        }
        
        greetingLabel.snp.makeConstraints { make in
            make.top.equalToSuperview().offset(40)
            make.left.right.equalToSuperview().inset(20)
        }
        
        if isCurrentDeviceiPad() {
            let height = UIScreen.main.bounds.width < UIScreen.main.bounds.height
            ? UIScreen.main.bounds.width / 1.5
            : UIScreen.main.bounds.height / 1.5
            
            imageView.snp.makeConstraints { make in
                make.top.equalTo(greetingLabel.snp.bottom).offset(20)
                make.left.right.equalToSuperview().inset(20)
                make.height.width.equalTo(height)
            }
        } else {
            imageView.snp.makeConstraints { make in
                make.top.equalTo(greetingLabel.snp.bottom).offset(20)
                make.left.right.equalToSuperview().inset(20)
                make.height.equalTo(300)
            }
        }
        
        descriptionLabel.snp.makeConstraints { make in
            make.top.equalTo(imageView.snp.bottom).offset(20)
            make.left.right.equalToSuperview().inset(20)
            make.bottom.lessThanOrEqualTo(nextButton.snp.top)
        }
        
        nextButton.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.bottom.equalToSuperview().offset(-40)
            make.height.equalTo(50)
            make.width.equalTo(150)
        }
    }
    
    @objc private func nextButtonTapped() {
        currentStep += 1
        if currentStep < descriptions.count, currentStep < images.count {
            descriptionLabel.text = descriptions[currentStep]
            imageView.image = UIImage(named: images[currentStep])
        } else {
            onFinish?()
            removeFromSuperview()
            print("Онбординг завершен")
        }
    }
    
    // MARK: - Close Button Action
    @objc private func closeButtonTapped() {
        removeFromSuperview()
    }
}

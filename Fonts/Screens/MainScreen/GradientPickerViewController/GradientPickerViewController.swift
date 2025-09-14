//
//  GradientPickerViewController.swift
//  Fonts
//
//  Created by Mikita on 7.01.25.
//

import UIKit
import SnapKit

class GradientPickerViewController: UIViewController {
    
    private var gradientView: UIView!
    private var gradientLayer: CAGradientLayer!
    
    // Массив с 20 градиентами
    private let gradients: [[UIColor]] = [
        [.red, .yellow],
        [.blue, .green],
        [.purple, .cyan],
        [.orange, .black],
        [.brown, .gray],
        [.white, .systemPink],
        [.systemBlue, .systemGreen],
        [.magenta, .lightGray],
        [.darkGray, .systemOrange],
        [.systemIndigo, .systemTeal],
        [.red, .cyan],
        [.green, .purple],
        [.blue, .orange],
        [.yellow, .brown],
        [.black, .white],
        [.systemPink, .systemBlue],
        [.systemGreen, .systemIndigo],
        [.systemTeal, .magenta],
        [.lightGray, .darkGray],
        [.systemOrange, .systemPink]
    ]
    
    private var currentGradientIndex: Int = 0
//    private var directionSlider: UISlider!
    private var colorSlider: UISlider!
    private var saveButton: UIButton!
    
    var saveTappedHandler: (([UIColor]) -> Void)?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        
        // Настроим градиентный слой на весь экран
        gradientView = UIView(frame: view.bounds)
        gradientLayer = CAGradientLayer()
        gradientLayer.frame = gradientView.bounds
        gradientView.layer.addSublayer(gradientLayer)
        view.addSubview(gradientView)
        
        // Настроим слайдер для изменения направления градиента
//        directionSlider = UISlider(frame: CGRect(x: 20, y: view.frame.height - 240, width: view.frame.width - 40, height: 30))
//        directionSlider.minimumValue = 0
//        directionSlider.maximumValue = 1
//        directionSlider.value = 0.5
//        directionSlider.addTarget(self, action: #selector(sliderChanged), for: .valueChanged)
//        view.addSubview(directionSlider)
        
        // Настроим слайдер для изменения выбора градиента
        colorSlider = UISlider(frame: CGRect(x: 20, y: view.frame.height - 200, width: view.frame.width - 40, height: 30))
        colorSlider.minimumValue = 0
        colorSlider.maximumValue = Float(gradients.count - 1)  // Максимум по количеству градиентов
        colorSlider.value = Float(currentGradientIndex)
        colorSlider.addTarget(self, action: #selector(colorSliderChanged), for: .valueChanged)
        view.addSubview(colorSlider)
        
        // Кнопка сохранить
        saveButton = UIButton(type: .system)
        saveButton.frame = CGRect(x: 20, y: 30, width: view.frame.width - 40, height: 40)
        saveButton.setTitle("Save".localized(), for: .normal)
        saveButton.addTarget(self, action: #selector(saveGradient), for: .touchUpInside)

        // Увеличиваем размер шрифта
        saveButton.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .bold)

        // Добавляем тень
        saveButton.layer.shadowColor = UIColor.black.cgColor
        saveButton.layer.shadowOffset = CGSize(width: 2, height: 2)
        saveButton.layer.shadowRadius = 4
        saveButton.layer.shadowOpacity = 0.4
        saveButton.layer.masksToBounds = false

        // Добавляем рамку
        saveButton.layer.borderWidth = 2
        saveButton.layer.borderColor = UIColor.systemBlue.cgColor
        saveButton.layer.cornerRadius = 10

        // Добавляем фон
        saveButton.backgroundColor = UIColor.systemBlue
        saveButton.setTitleColor(.white, for: .normal)

        view.addSubview(saveButton)
        
        updateGradient()
    }
    
    @objc private func sliderChanged() {
        updateGradient()
    }
    
    @objc private func colorSliderChanged() {
        currentGradientIndex = Int(colorSlider.value)
        updateGradient()
    }
    
    @objc private func saveGradient() {
        guard gradients.indices.contains(currentGradientIndex) else { return }
        saveTappedHandler?(gradients[currentGradientIndex])
    }
    
    private func updateGradient() {
        // Получаем текущий набор цветов для выбранного градиента
        let colors = gradients[currentGradientIndex]
        
        // Настроим градиент с учетом направления слайдера
        gradientLayer.colors = colors.map { $0.cgColor }
        
//        let direction = CGFloat(directionSlider.value)
//        gradientLayer.startPoint = CGPoint(x: direction, y: 0)
//        gradientLayer.endPoint = CGPoint(x: 1 - direction, y: 1)
    }
}

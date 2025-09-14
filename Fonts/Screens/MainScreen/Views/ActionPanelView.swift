//
//  ActionPanelView.swift
//  Fonts
//
//  Created by Mikita on 7.01.25.
//

import UIKit

protocol ActionPanelViewDelegate {
    func showPhotoPicker()
    func showGradientPicker()
    func saveToGalery()
    func openShare()
    func openAIChat()
    func openFilters()
    func addText()
}

class ActionPanelView: UIView {
    
    private let buttonCount = 5
    private var buttons: [UIButton] = []

    var delegate: ActionPanelViewDelegate?
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupButtons()
        layoutButtons()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupButtons()
        layoutButtons()
    }
    
    private func setupButtons() {
        let buttonImages = [
            UIImage(systemName: "photo"),
            UIImage(systemName: "paintpalette"),
            UIImage(systemName: "textformat"),
            UIImage(systemName: "square.and.arrow.down"),
            UIImage(systemName: "square.and.arrow.up"),
//            UIImage(systemName: "paintbrush"), // filters
            UIImage()
        ]
        
        for (index, image) in buttonImages.enumerated() {
            let button = UIButton(type: .system)
            button.setImage(image, for: .normal)
            button.tintColor = .black
            button.tag = index
            buttons.append(button)
            addSubview(button)
            
            // Применяем фоновый цвет с радиусом
            button.backgroundColor = .white
            button.layer.cornerRadius = 22 // Радиус для круглой кнопки
            button.layer.masksToBounds = true
            
            button.increaseHitArea(by: 20) // Увеличиваем область нажатия на 20 пикселей

            switch index {
            case 0:
                button.addTarget(self, action: #selector(openGallery), for: .touchUpInside)
            case 1:
                button.addTarget(self, action: #selector(openColors), for: .touchUpInside)
            case 2:
                button.addTarget(self, action: #selector(addText), for: .touchUpInside)
            case 3:
                button.addTarget(self, action: #selector(saveToGalery), for: .touchUpInside)
            case 4:
                button.addTarget(self, action: #selector(openShare), for: .touchUpInside)
//            case 5:
//                button.addTarget(self, action: #selector(openShare), for: .touchUpInside)
            case 5:
                button.addTarget(self, action: #selector(openAIChat), for: .touchUpInside)
                button.setTitle("AI", for: .normal)
                button.titleLabel?.font = UIFont.systemFont(ofSize: 26)
                button.setTitleColor(.black, for: .normal)
            default: break
            }
        }
    }
    
    private func layoutButtons() {
        guard buttonCount > 1 else { return }
        
        let centerY = bounds.midY / 1.5
        let spacing: CGFloat = 26 // Увеличим расстояние между кнопками
        
        for (index, button) in buttons.enumerated() {
            let adjustedIndex = CGFloat(index) * 2 // Делаем промежутки между кнопками больше
            let offsetY = spacing * adjustedIndex
            
            let buttonSize: CGFloat = 44
            button.frame = CGRect(
                x: 0,
                y: centerY - buttonSize / 2 + offsetY,
                width: buttonSize,
                height: buttonSize
            )
        }
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        layoutButtons() // Recalculate layout on size changes
    }
    
    @objc private func openGallery() {
        delegate?.showPhotoPicker()
    }
    
    @objc private func openColors() {
        delegate?.showGradientPicker()
    }
    
    @objc private func saveToGalery() {
        delegate?.saveToGalery()
    }
    
    @objc private func openShare() {
        delegate?.openShare()
    }
    
    @objc private func openAIChat() {
        delegate?.openAIChat()
    }
    
    @objc private func addText() {
        delegate?.addText()
    }
    
    @objc private func openFilters() {
        delegate?.openFilters()
    }
}

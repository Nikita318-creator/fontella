//
//  MainWorkSpaceView.swift
//  Fonts
//
//  Created by Mikita on 7.01.25.
//

import UIKit
import SnapKit

class MainWorkSpaceView: UIView {
    
    let bacckgraundImageView = UIImageView()
    let helpImageView = UIImageView()
    let helpLabel = UILabel()
    var instructionImageView: UIImageView?  // Новая картинка для инструкции

    let button1 = UIButton(type: .system)
    let button2 = UIButton(type: .system)
    let button3 = UIButton(type: .system)

    let scrollView = UIScrollView()

    weak var vcView: UIView?
    
    let clearView = UIView()
    var drawingView = DrawingView()
    
    func setup() {
        // Настроим фоновое изображение
        bacckgraundImageView.contentMode = .scaleAspectFit
        addSubview(bacckgraundImageView)
        bacckgraundImageView.snp.makeConstraints { make in
            make.edges.equalToSuperview()  // Занимает весь экран
        }
        
        // Настроим иконку [i]
        helpImageView.image = UIImage(systemName: "info.circle")  // Системная иконка
        helpImageView.tintColor = .gray
        addSubview(helpImageView)
        
        helpImageView.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.centerY.equalToSuperview().offset(-20)
            make.width.height.equalTo(40)
        }
        
        // Настроим текст под иконкой
        helpLabel.text = "Help".localized()
        helpLabel.font = UIFont(name: "Avenir Next", size: 14) ?? UIFont.systemFont(ofSize: 14)
        helpLabel.textAlignment = .center
        helpLabel.textColor = .systemGray
        helpLabel.numberOfLines = 0
        addSubview(helpLabel)
        
        helpLabel.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(helpImageView.snp.bottom).offset(8)
        }
        
        helpImageView.isUserInteractionEnabled = true
        helpLabel.isUserInteractionEnabled = true
        helpImageView.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(handleHelpTap)))
        helpLabel.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(handleHelpTap)))
    }
    
    func hideHelpButton(hide: Bool) {
        helpImageView.isHidden = hide
        helpLabel.isHidden = hide
    }
    
    @objc func handleHelpTap() {
        // Создаем image view для инструкции
        if instructionImageView == nil {
            instructionImageView = UIImageView(image: UIImage(named: "help"))  // Загружаем картинку с инструкцией
            instructionImageView?.contentMode = .scaleAspectFill
            instructionImageView?.isUserInteractionEnabled = true
            superview?.addSubview(instructionImageView!)
            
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

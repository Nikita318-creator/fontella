//
//  TextImageView.swift
//  Fonts
//
//  Created by Mikita on 9.01.25.
//

import UIKit
import SnapKit

protocol TextImageViewDelegate {
    func handleTap()
    func handleDeleted()
}

class TextImageView: UIImageView {
    
    var delegate: TextImageViewDelegate?
    
    // Местоположение для хранения начального масштаба и угла вращения
    private var initialTransform: CGAffineTransform = .identity
    private var initialRotation: CGFloat = 0
    private var initialCenter: CGPoint = .zero
    private var isDeleting = false

    // Функция для настройки жестов
    func setup() {
        // Разрешаем взаимодействие с изображением (по умолчанию оно выключено)
        isUserInteractionEnabled = true
        
        // Добавляем обработчик для тапов (нажатие на изображение)
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(handleTap))
        addGestureRecognizer(tapGesture)
        
        // Добавляем обработчик для перетаскивания (панорамирование)
        let panGesture = UIPanGestureRecognizer(target: self, action: #selector(handlePan))
        addGestureRecognizer(panGesture)
        
        // Добавляем обработчик для свайпов
        let swipeGesture = UISwipeGestureRecognizer(target: self, action: #selector(handleSwipe))
        swipeGesture.direction = .left // Можно изменить направление свайпа
        addGestureRecognizer(swipeGesture)
        
        // Добавляем обработчик для масштабирования (щипок)
        let pinchGesture = UIPinchGestureRecognizer(target: self, action: #selector(handlePinch))
        addGestureRecognizer(pinchGesture)
        
        // Добавляем обработчик для вращения
        let rotationGesture = UIRotationGestureRecognizer(target: self, action: #selector(handleRotation))
        addGestureRecognizer(rotationGesture)
    }
    
    // Обработчик для тапов
    @objc func handleTap() {
        delegate?.handleTap()
    }
    
    @objc func handlePan(gesture: UIPanGestureRecognizer) {
        let translation = gesture.translation(in: self.superview)
        
        // Сохраняем начальную позицию при начале жеста
        if gesture.state == .began {
            initialCenter = self.center
        }
        
        // Перемещаем изображение в соответствии с движением пальца
        self.center = CGPoint(x: self.center.x + translation.x, y: self.center.y + translation.y)
        
        // Сбрасываем изменения, чтобы не было накопления смещения
        gesture.setTranslation(.zero, in: self.superview)
        
        // Получаем точку положения пальца на экране
        let touchLocation = gesture.location(in: self.superview)
        
        // Получаем границы экрана (superview)
        if let superview = self.superview {
            let superviewBounds = superview.bounds
            
            // Определяем, близка ли точка пальца к краю экрана
            let margin: CGFloat = 60.0 // минимальное расстояние от края, чтобы подсветить
            let isNearEdge = touchLocation.x < margin || touchLocation.x > superviewBounds.width - margin ||
                             touchLocation.y < margin || touchLocation.y > superviewBounds.height - margin
            
            // Если палец близко к краю экрана, подсвечиваем элемент красным
            if isNearEdge {
                isDeleting = true
                layer.masksToBounds = true
                layer.cornerRadius = 30
                backgroundColor = .red.withAlphaComponent(0.1)
            } else {
                isDeleting = false
                backgroundColor = .clear
            }
        }
        
        // Когда панорамирование завершено, можно что-то сделать
        if gesture.state == .ended {
            if isDeleting {
                delegate?.handleDeleted()
                UIView.animate(withDuration: 0.3) {
                    self.center = self.initialCenter
                }
            }
            
            isDeleting = false
            backgroundColor = .clear
            print("Pan gesture ended")
        }
    }
    
    // Обработчик для свайпов
    @objc func handleSwipe() {
        print("Swiped left!")
        // Действия для свайпа, например:
        // - Удалить изображение
        // - Переключиться на другое изображение
    }
    
    // Обработчик для масштабирования (щипок)
    @objc func handlePinch(gesture: UIPinchGestureRecognizer) {
        // Получаем текущий масштаб и применяем его к трансформации изображения
        if gesture.state == .began {
            initialTransform = self.transform // Сохраняем начальное состояние
        }
        
        // Масштабируем изображение по фактору жеста
        let scale = gesture.scale
        self.transform = initialTransform.scaledBy(x: scale, y: scale)
        
        // Когда жест завершён, сбрасываем трансформацию, если нужно
        if gesture.state == .ended {
            initialTransform = self.transform // Сохраняем новое масштабирование
            print("Pinch gesture ended")
        }
    }
    
    // Обработчик для вращения
    @objc func handleRotation(gesture: UIRotationGestureRecognizer) {
        // Получаем угол вращения
        let rotation = gesture.rotation
        
        if gesture.state == .began {
            initialRotation = atan2(self.transform.b, self.transform.a) // Сохраняем начальный угол
        }
        
        // Применяем вращение
        let newRotation = initialRotation + rotation
        self.transform = CGAffineTransform(rotationAngle: newRotation)
        
        // Когда жест завершён, обновляем угол
        if gesture.state == .ended {
            initialRotation = newRotation // Сохраняем новый угол
            print("Rotation gesture ended")
        }
    }
}

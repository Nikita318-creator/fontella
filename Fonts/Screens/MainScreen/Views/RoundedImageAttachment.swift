//
//  RoundedImageAttachment.swift
//  Fontella
//
//  Created by Mikita on 4.03.25.
//

import UIKit

class RoundedImageAttachment: NSTextAttachment {
    var textChar: Character?
    
    override func image(forBounds imageBounds: CGRect, textContainer: NSTextContainer?, characterIndex: Int) -> UIImage? {
        guard textChar != " " else { return self.image }
        
        guard let originalImage = self.image else { return nil }

        let size = imageBounds.size
        let renderer = UIGraphicsImageRenderer(size: size)

        return renderer.image { context in
            let rect = CGRect(origin: .zero, size: size)
            let path = UIBezierPath(roundedRect: rect, cornerRadius: 5)
            
            // Обрезаем изображение по закругленным углам
            path.addClip()
            originalImage.draw(in: rect)
            
            // Добавляем рамку (цвет и толщину меняй тут)
            UIColor.black.setStroke()  // Цвет рамки
            path.lineWidth = 2          // Толщина рамки
            path.stroke()
        }
    }
}

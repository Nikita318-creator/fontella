//
//  DrawingView.swift
//  Fontella
//
//  Created by Mikita on 22.01.25.
//

import UIKit

class DrawingView: UIView {
    
    private var path = UIBezierPath()
    private var lines: [(path: UIBezierPath, color: UIColor)] = []
    
    // Глобальные параметры
    var lineColor: UIColor = .systemRed
    var lineWidth: CGFloat = 5.0
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupView()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupView()
    }
    
    private func setupView() {
        backgroundColor = .clear
        isMultipleTouchEnabled = false
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard let touch = touches.first else { return }
        let startPoint = touch.location(in: self)
        path = UIBezierPath()
        path.lineWidth = lineWidth
        path.move(to: startPoint)
    }
    
    override func touchesMoved(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard let touch = touches.first else { return }
        let currentPoint = touch.location(in: self)
        path.addLine(to: currentPoint)
        lines.append((path.copy() as! UIBezierPath, lineColor))  // Сохраняем текущую линию с цветом
        setNeedsDisplay()
    }
    
    override func draw(_ rect: CGRect) {
        for (line, color) in lines {
            color.setStroke()
            line.stroke()
        }
        lineColor.setStroke()
        path.stroke()
    }
}


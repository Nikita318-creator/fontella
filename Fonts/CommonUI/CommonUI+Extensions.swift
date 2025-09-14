//
//  Colors.swift
//  Fonts
//
//  Created by Mikita on 7.01.25.
//

import UIKit

extension String {
    func localized() -> String {
        return NSLocalizedString(self, comment: "")
    }
}

extension UIViewController {
    func showOneButtonAlert(title: String, message: String, action: @escaping (() -> Void)) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        let action = UIAlertAction(title: "Ok".localized(), style: .default) { _ in action() }
        alert.addAction(action)
        present(alert, animated: true, completion: nil)
    }
}

extension UIButton {
    
    // Увеличиваем область нажатия без изменения визуального размера
    func increaseHitArea(by amount: CGFloat) {
        let newInsets = UIEdgeInsets(
            top: -amount,
            left: -amount,
            bottom: -amount,
            right: -amount
        )
        self.contentEdgeInsets = newInsets
    }
}

extension Array {
    subscript(safe index: Int) -> Element? {
        return indices.contains(index) ? self[index] : nil
    }
}

extension Notification.Name {
    static let subscriptionStatusChanged = Notification.Name("subscriptionStatusChanged")
}

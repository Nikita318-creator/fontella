//
//  AIChatInputView.swift
//  Mom
//
//  Created by Mikita on 31.01.25.
//

import UIKit
import SnapKit

class AIChatInputView: UIView {
    
    var sendMessageHandler: ((String) -> Void)?
    
    let textView: UITextView = {
        let tv = UITextView()
        tv.backgroundColor = UIColor(red: 245/255, green: 235/255, blue: 220/255, alpha: 1)
        tv.font = UIFont(name: "Avenir Next", size: 18)
        tv.textColor = UIColor(red: 70/255, green: 70/255, blue: 70/255, alpha: 1)
        tv.layer.cornerRadius = 10
        tv.layer.borderWidth = 1
        tv.layer.borderColor = UIColor.lightGray.cgColor
        tv.textContainerInset = UIEdgeInsets(top: 10, left: 10, bottom: 10, right: 10)
        return tv
    }()
    
    private lazy var sendButton: UIButton = {
        let button = UIButton(type: .system)
        button.setImage(UIImage(systemName: "paperplane.fill"), for: .normal)
        button.tintColor = UIColor(red: 85/255, green: 164/255, blue: 248/255, alpha: 1)
        button.addTarget(self, action: #selector(sendMessage), for: .touchUpInside)
        return button
    }()
    
    func setup() {
        addSubview(textView)
        addSubview(sendButton)
        
        textView.snp.makeConstraints { make in
            make.top.leading.equalToSuperview().offset(10)
            make.bottom.equalToSuperview().offset(-10)
            make.trailing.equalTo(sendButton.snp.leading).offset(-10)
            make.height.equalTo(40)
        }
        
        sendButton.snp.makeConstraints { make in
            make.trailing.equalToSuperview().offset(-10)
            make.centerY.equalTo(textView)
            make.width.height.equalTo(40)
        }
    }
    
    @objc private func sendMessage() {
        guard let text = textView.text, !text.isEmpty else { return }
        sendMessageHandler?(text)
        textView.text = ""
    }
}

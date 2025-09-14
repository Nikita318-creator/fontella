import UIKit
import SnapKit

class ChatCell: UITableViewCell {
    
    static let identifier = "ChatCell"
    
    private let messageLabel = UILabel()
    private let containerView = UIView()
    private let loader = UIActivityIndicatorView(style: .medium)

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        
        backgroundColor = .clear // Убираем фон ячейки
        
        containerView.layer.cornerRadius = 15
        containerView.layer.masksToBounds = true
        containerView.backgroundColor = .systemGray // Цвет фона для сообщений

        messageLabel.numberOfLines = 0
        messageLabel.font = UIFont(name: "Avenir Next", size: 20)
        messageLabel.textColor = .white
        messageLabel.textAlignment = .center
        messageLabel.layer.shadowColor = UIColor.black.cgColor
        messageLabel.layer.shadowOffset = CGSize(width: 1, height: 1)
        messageLabel.layer.shadowOpacity = 0.7
        messageLabel.layer.shadowRadius = 3
        
        if isCurrentDeviceiPad() {
            messageLabel.font = UIFont(name: "Avenir Next", size: 30)
        }
        
        containerView.addSubview(messageLabel)
        contentView.addSubview(containerView)
        
        containerView.snp.makeConstraints { make in
            make.top.equalTo(contentView).offset(10)
            make.leading.equalTo(contentView).offset(20)
            make.trailing.equalTo(contentView).inset(UIScreen.main.bounds.width / 4)
            make.bottom.equalTo(contentView).offset(-10)
        }
        
        messageLabel.snp.makeConstraints { make in
            make.edges.equalTo(containerView).inset(15)
        }
        
        loader.isHidden = false
        loader.hidesWhenStopped = true
        containerView.addSubview(loader)
        
        // Констрейнты для лоадера, он будет по центру контейнера
        loader.snp.makeConstraints { make in
            make.center.equalTo(containerView)
            make.size.equalTo(50)
        }
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func configure(message: String, isUserMessage: Bool) {
        messageLabel.text = message
        loader.stopAnimating()
        loader.isHidden = true

        // Изменяем стиль ячейки в зависимости от того, кто отправил сообщение
        if isUserMessage {
            containerView.backgroundColor = UIColor(red: 72/255.0, green: 105/255.0, blue: 147/255.0, alpha: 1.0) // .systemBlue
            messageLabel.textColor = .white
            containerView.snp.remakeConstraints { make in
                make.top.equalTo(contentView).offset(10)
                make.leading.equalTo(contentView).inset(UIScreen.main.bounds.width / 5)
                make.trailing.equalTo(contentView).inset(20)
                make.bottom.equalTo(contentView).offset(-10)
            }
        } else {
            containerView.backgroundColor = UIColor(red: 36/255.0, green: 48/255.0, blue: 63/255.0, alpha: 1.0) // .systemGray6 // Цвет фона для сообщений от бота
            messageLabel.textColor = .white
            containerView.snp.remakeConstraints { make in
                make.top.equalTo(contentView).offset(10)
                make.leading.equalTo(contentView).offset(20)
                make.trailing.equalTo(contentView).inset(UIScreen.main.bounds.width / 5)
                make.bottom.equalTo(contentView).offset(-10)
            }
        }
    }
    
    func configureLoader() {
        messageLabel.text = ""
        loader.startAnimating()
        containerView.backgroundColor =  UIColor(red: 36/255.0, green: 48/255.0, blue: 63/255.0, alpha: 1.0) // Яркий персиково-розовый

//        messageLabel.textColor = .white
        containerView.snp.remakeConstraints { make in
            make.top.equalTo(contentView).offset(10)
            make.leading.equalTo(contentView).offset(20)
            make.trailing.equalTo(contentView).inset(UIScreen.main.bounds.width / 4)
            make.bottom.equalTo(contentView).offset(-10)
        }
    }
}

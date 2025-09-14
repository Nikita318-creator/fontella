import UIKit
import SnapKit

class AIChatView: UIView {
    // "AIBot.subscribe" - to buy pro
    static var currentFontNumber: Int = 0

    // TableView для отображения сообщений
    private let tableView = UITableView()
    private let backButton = UIButton(type: .system)
    private let inputTextView = AIChatInputView()
    private var keyboardOffset: CGFloat = 0

    private let subsView = SubsView()

    let viewModel = AIChatViewModel()
    
    func setup() {
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillShow(_:)), name: UIResponder.keyboardWillShowNotification, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillHide), name: UIResponder.keyboardWillHideNotification, object: nil)

        backgroundColor = .black

        addSubview(inputTextView)
        inputTextView.setup()
        inputTextView.sendMessageHandler = { [weak self] text in
            self?.viewModel.sendMessage(text)
        }
        viewModel.onMessagesUpdated = { [weak self] isSucced in
            if !isSucced {
                DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                    self?.openSubsView()
                }
            }
            
            self?.tableView.reloadData()
            self?.scrollToBottom()
        }
        
        // Настроим таблицу
        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(ChatCell.self, forCellReuseIdentifier: ChatCell.identifier)
        tableView.separatorStyle = .none // Убираем разделители
        tableView.showsVerticalScrollIndicator = false // Отключаем вертикальный скроллбар
        tableView.allowsSelection = false
        tableView.backgroundColor = UIColor(red: 26/255.0, green: 33/255.0, blue: 44/255.0, alpha: 1.0)

        addSubview(tableView)
        
        let titleLabel = UILabel()
        titleLabel.text = "FontellaAIChat".localized() + " 💬"
        titleLabel.textAlignment = .center
        titleLabel.font = UIFont(name: "Helvetica Neue Bold", size: 30) ?? UIFont.boldSystemFont(ofSize: 30)
        if isCurrentDeviceiPad() {
            titleLabel.font = UIFont(name: "Helvetica Neue Bold", size: 40) ?? UIFont.boldSystemFont(ofSize: 40)
        }
        titleLabel.textColor = .white
        titleLabel.adjustsFontSizeToFitWidth = true
        titleLabel.minimumScaleFactor = 0.5

        addSubview(titleLabel)
        
        backButton.setImage(UIImage(systemName: "chevron.backward"), for: .normal) // Системная иконка
        backButton.tintColor = .white
        backButton.addTarget(self, action: #selector(backButtonTapped), for: .touchUpInside)
        addSubview(backButton)

        titleLabel.snp.makeConstraints { make in
            make.top.equalTo(self.safeAreaLayoutGuide).offset(20)
            make.leading.equalTo(self).offset(40)
            make.trailing.equalTo(self).offset(-20)
        }
        
        tableView.snp.makeConstraints { make in
            make.top.equalTo(titleLabel.snp.bottom).offset(20)
            make.leading.trailing.equalTo(self)
            make.bottom.equalTo(inputTextView.snp.top)
        }
        
        backButton.snp.makeConstraints { make in
            make.centerY.equalTo(titleLabel)
            make.leading.equalTo(self).inset(20)
            make.trailing.equalTo(titleLabel.snp.leading)
        }
        
        inputTextView.snp.makeConstraints { make in
            make.leading.trailing.equalTo(self)
            make.bottom.equalTo(self)//.inset(30)
            make.height.equalTo(60)
        }
        self.viewModel.sendFirstMessage()
    }
    
    @objc private func backButtonTapped() {
        removeFromSuperview()
    }
    
    @objc private func keyboardWillShow(_ notification: Notification) {
        guard let keyboardFrame = notification.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? CGRect else { return }
        keyboardOffset = keyboardFrame.height - 80
        if isCurrentDeviceiPad() {
            keyboardOffset = keyboardFrame.height
        }
        updateKeyboardConstraints()
    }

    @objc private func keyboardWillHide() {
        keyboardOffset = 0
        updateKeyboardConstraints()
    }
    
    private func updateKeyboardConstraints() {
        UIView.animate(withDuration: 0.3) { [self] in
            inputTextView.snp.updateConstraints { make in
                make.bottom.equalTo(self).inset(keyboardOffset)
            }
            self.layoutIfNeeded()
            scrollToBottom()
        }
    }
    
    private func scrollToBottom() {
        guard !viewModel.messagesAI.isEmpty else { return }
        let targetRow = viewModel.messagesAI.count - 1
        let numberOfRows = tableView.numberOfRows(inSection: 0)
        
        guard numberOfRows > targetRow else { return }
        
        let indexPath = IndexPath(row: targetRow, section: 0)
        tableView.scrollToRow(at: indexPath, at: .bottom, animated: true)
    }

    private func openSubsView() {
        inputTextView.textView.resignFirstResponder()
        superview?.addSubview(subsView)
        
        subsView.snp.makeConstraints { make in
            make.edges.equalToSuperview()  // Размер картинки
        }
        
        subsView.transform = CGAffineTransform(translationX: 0, y: -UIScreen.main.bounds.height)
        
        UIView.animate(withDuration: 1.0, delay: 0, usingSpringWithDamping: 0.7, initialSpringVelocity: 1.0, options: .curveEaseInOut, animations: {
            self.subsView.transform = .identity  // Снимаем трансформацию, чтобы она вернулась в исходное положение
        }, completion: { [weak self] _ in
            self?.subsView.scrollView.scrollToBottom()
        })
    }
    
    deinit {
        NotificationCenter.default.removeObserver(self)
    }

}

extension AIChatView: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.messagesAI.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: ChatCell.identifier, for: indexPath) as! ChatCell
        
        if viewModel.messagesAI[indexPath.row].isLoading {
            cell.configureLoader()
        } else {
            cell.configure(
                message: viewModel.messagesAI[indexPath.row].content,
                isUserMessage: viewModel.messagesAI[indexPath.row].role == "user"
            )
        }
        return cell
    }
    
//    func scrollViewDidScroll(_ scrollView: UIScrollView) {
//        
//    }
//    
//    func scrollViewDidEndDecelerating(_ scrollView: UIScrollView) {
//         
//    }
    
    func scrollViewDidEndDragging(_ scrollView: UIScrollView, willDecelerate decelerate: Bool) {
        inputTextView.textView.resignFirstResponder()
    }
}

extension UIView {
    func isCurrentDeviceiPad() -> Bool {
        return UIDevice.current.userInterfaceIdiom == .pad
    }
}

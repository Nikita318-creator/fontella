//
//  DraftsViewController.swift
//  Fonts
//
//  Created by Mikita on 10.01.25.
//

import UIKit
import SnapKit

class DraftsViewController: UIViewController {
    
    private let tableView = UITableView()
    private var viewModel = DraftViewModel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        setupTableView()
        tableView.reloadData()
    }
    
    private func setupTableView() {
        view.backgroundColor = .black

        tableView.register(DraftTableViewCell.self, forCellReuseIdentifier: "DraftTableViewCell")
        tableView.dataSource = self
        tableView.delegate = self
        tableView.rowHeight = 300
        tableView.separatorStyle = .none
        view.addSubview(tableView)
        
        tableView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
    }
}

extension DraftsViewController: UITableViewDataSource, UITableViewDelegate {
    
    // Указываем количество секций
    func numberOfSections(in tableView: UITableView) -> Int {
        return 1 // Так как у нас только одна секция
    }
    
    // Указываем количество строк в секции
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.data.count
    }
    
    // Настройка ячеек таблицы
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "DraftTableViewCell", for: indexPath) as? DraftTableViewCell else {
            return UITableViewCell()
        }
        cell.configure(with: viewModel.data[indexPath.row])
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        guard let image = viewModel.data[indexPath.row].image else { return }
        
        DataManager.shared.currentDraftID = viewModel.data[indexPath.row].id
        let mainVC = ViewController()
        mainVC.setFromDrafts(image: image)
        
        if isCurrentDeviceiPad() {
            mainVC.modalPresentationStyle = .fullScreen
        }
        
        present(mainVC, animated: true, completion: nil)
    }
    
    func isCurrentDeviceiPad() -> Bool {
        return UIDevice.current.userInterfaceIdiom == .pad
    }
    
    // Заголовок для секции
    func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        return "Drafts.Header".localized()
    }

    // Настроим стиль заголовка
    func tableView(_ tableView: UITableView, willDisplayHeaderView view: UIView, forSection section: Int) {
        guard let header = view as? UITableViewHeaderFooterView else { return }
        
        // Настройка текста
        header.textLabel?.font = UIFont.boldSystemFont(ofSize: 20)
        header.textLabel?.textColor = .darkGray
        header.textLabel?.textAlignment = .center
        
        // Увеличиваем ширину заголовка, чтобы предотвратить обрезание
        header.textLabel?.numberOfLines = 0 // позволяет перенести текст на несколько строк
        header.textLabel?.lineBreakMode = .byWordWrapping // переносить текст по словам
        header.textLabel?.frame = CGRect(x: 0, y: 0, width: tableView.frame.size.width, height: header.frame.size.height)
    }
}

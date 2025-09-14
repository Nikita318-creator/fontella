//
//  DraftTableViewCell.swift
//  Fonts
//
//  Created by Mikita on 10.01.25.
//

import UIKit
import SnapKit

class DraftTableViewCell: UITableViewCell {
    private let draftImageView = UIImageView()
    private let dateLabel = UILabel()

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupViews()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupViews() {
        contentView.addSubview(draftImageView)
        draftImageView.contentMode = .scaleAspectFill
        draftImageView.layer.cornerRadius = 15
        draftImageView.layer.masksToBounds = true
        draftImageView.clipsToBounds = true
        draftImageView.snp.makeConstraints { make in
            make.top.left.right.equalToSuperview().inset(10)
            make.height.equalTo(250)
        }
        
        contentView.addSubview(dateLabel)
        dateLabel.font = .systemFont(ofSize: 14)
        dateLabel.textColor = .darkGray
        dateLabel.snp.makeConstraints { make in
            make.top.equalTo(draftImageView.snp.bottom).offset(5)
            make.left.right.equalToSuperview().inset(10)
        }
    }
    
    func configure(with viewModel: DraftModel) {
        draftImageView.image = viewModel.image
        dateLabel.text = viewModel.date
    }
}

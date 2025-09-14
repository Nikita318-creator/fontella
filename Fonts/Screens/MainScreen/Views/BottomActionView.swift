//
//  BottomActionView.swift
//  Fontella
//
//  Created by Mikita on 22.01.25.
//

import UIKit
import SnapKit
import CoreImage

class BottomActionView: UIView {
    
    let button1 = UIButton(type: .system)
    let button2 = UIButton(type: .system)
    let button3 = UIButton(type: .system)
    var originalImage: UIImage?
    
    let scrollView = UIScrollView()
    
    weak var vcView: UIView?
    
    let clearView = UIView()
    var drawingView = DrawingView()
    
    var bacckgraundImageView: UIImageView {
        return getBackImageHandler?() ?? UIImageView()
    }
    
    var getBackImageHandler: (() -> UIImageView)?
    var updateConstraintsHandler: ((Bool) -> Void)?
    var approveHandler: ((String) -> Void)?

    func setup() {
        setupBottomButtons()
        
        clearView.backgroundColor = .clear
        let tapClearGesture = UITapGestureRecognizer(target: self, action: #selector(clearViewTapped))
        clearView.addGestureRecognizer(tapClearGesture)
        addSubview(clearView)
        clearView.snp.makeConstraints { make in
            make.top.leading.trailing.equalToSuperview()
            make.bottom.equalTo(button1.snp.top).offset(20)
        }
        clearView.isHidden = true
    }
    
    private func setupBottomButtons() {
        // Кнопка 1
        button1.setTitle("AI", for: .normal)
        button1.tintColor = UIColor.white
        addSubview(button1)
        button1.snp.makeConstraints { make in
            make.bottom.equalToSuperview().offset(-20)
            make.left.equalToSuperview().offset(50)
            make.width.height.equalTo(40)
        }
        
        // Кнопка 2
        button2.setImage(UIImage(systemName: "paintbrush"), for: .normal)
        button2.tintColor = UIColor.white
        addSubview(button2)
        button2.snp.makeConstraints { make in
            make.bottom.equalToSuperview().offset(-20)
            make.centerX.equalToSuperview()
            make.width.height.equalTo(40)
        }
        
        // Кнопка 3
        //        button3.setImage(UIImage(systemName: "wand.and.stars"), for: .normal)
        button3.setImage(UIImage(systemName: "pencil"), for: .normal)
        button3.tintColor = UIColor.white
        addSubview(button3)
        button3.snp.makeConstraints { make in
            make.bottom.equalToSuperview().offset(-20)
            make.right.equalToSuperview().offset(-50)
            make.width.height.equalTo(40)
        }
        
        button1.backgroundColor = .black.withAlphaComponent(0.8)
        button1.clipsToBounds = true
        button1.layer.cornerRadius = 5
        button1.layer.borderWidth = 2
        button1.layer.borderColor = UIColor.white.cgColor
        
        button2.backgroundColor = .black.withAlphaComponent(0.8)
        button2.clipsToBounds = true
        button2.layer.cornerRadius = 5
        button2.layer.borderWidth = 2
        button2.layer.borderColor = UIColor.white.cgColor
        
        button3.backgroundColor = .black.withAlphaComponent(0.8)
        button3.clipsToBounds = true
        button3.layer.cornerRadius = 5
        button3.layer.borderWidth = 2
        button3.layer.borderColor = UIColor.white.cgColor
        
        // Пример добавления действий к кнопкам
        button1.addTarget(self, action: #selector(button1Action), for: .touchUpInside)
        button2.addTarget(self, action: #selector(button2Action), for: .touchUpInside)
        button3.addTarget(self, action: #selector(button3Action), for: .touchUpInside)
        showMainButtons(isHidden: true)
    }
    
    @objc private func button1Action() {
        updateConstraintsHandler?(false)
        self.layoutIfNeeded()
        
        let aiChatView = AIChatView()
        aiChatView.setup()
        addSubview(aiChatView)
        aiChatView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        
//        aiChatView.goBackHandler = { [ weak self] in
//            aiChatView.removeFromSuperview()
//            self?.updateConstraintsHandler?(true)
//        }
//        
//        aiChatView.approveHandler = { [weak self] approvedText in
//            self?.approveHandler?(approvedText)
//            self?.showMainButtons(isHidden: false)
//        }
    }
    
    func showMainButtons(isHidden: Bool) {
        button1.isHidden = isHidden
        button2.isHidden = isHidden
        button3.isHidden = isHidden
        
        if !isHidden {
            scrollView.subviews.forEach { $0.removeFromSuperview() }
            scrollView.removeFromSuperview()
            
            updateConstraintsHandler?(true)
        }
    }
    
    @objc private func button2Action() {
        updateConstraintsHandler?(false)
        self.layoutIfNeeded()
        
        clearView.isHidden = false
        
        showMainButtons(isHidden: true)
        
        // MARK: - Добавляем фильтры на скролл
        let filterNames = [
            "", "CIPhotoEffectMono", "CIPhotoEffectNoir", "CIPhotoEffectTransfer",
            "CIPhotoEffectChrome", "CIPhotoEffectFade", "CIPhotoEffectInstant",
            "CIPhotoEffectProcess", "CIPhotoEffectTonal", "CISepiaTone", "0"
        ]
        
        scrollView.showsHorizontalScrollIndicator = false
        scrollView.contentSize = CGSize(width: filterNames.count * 60, height: 60)
        addSubview(scrollView)
        scrollView.snp.makeConstraints { make in
            make.bottom.equalToSuperview().offset(-20)
            make.left.equalToSuperview().offset(0)
            make.right.equalToSuperview().offset(0)
            make.height.equalTo(60)
        }
        
        // Генерируем кнопки фильтров
        let filterButtons = filterNames.map { filterName -> UIButton in
            let button = UIButton(type: .system)
            button.imageView?.contentMode = .scaleAspectFit
            button.addTarget(self, action: #selector(applyFilterAction(_:)), for: .touchUpInside)
            button.tag = filterName.hash // Используем хеш имени фильтра для идентификации
            
            button.clipsToBounds = true
            button.layer.cornerRadius = 5
            button.layer.borderWidth = 2
            button.layer.borderColor = UIColor.systemGray.cgColor
            
            guard !filterName.isEmpty else {
                button.setImage(UIImage(systemName: "slash.circle"), for: .normal)
                button.tintColor = .systemGray
                return button
            }
            
            guard filterName != "0" else {
                button.layer.borderWidth = 0
                return button
            }
            
            // Пример: Используем иконку "camera.fill" для всех фильтров
            let icon = UIImage(named: "f")?.withRenderingMode(.alwaysOriginal)
            
            // Применяем фильтр
            let ciImage = CIImage(image: icon ?? UIImage())
            let filter = CIFilter(name: filterName)
            filter?.setValue(ciImage, forKey: kCIInputImageKey)
            // filter?.setValue(0.8, forKey: kCIInputIntensityKey)  // Можно добавить интенсивность фильтра
            
            guard let outputImage = filter?.outputImage,
                  let context = CIContext(options: nil).createCGImage(outputImage, from: outputImage.extent) else {
                return button
            }
            
            // Устанавливаем отфильтрованную картинку на кнопку
            button.setImage(UIImage(cgImage: context).withRenderingMode(.alwaysOriginal), for: .normal)
            
            return button
        }
        
        // Добавляем кнопки в scrollView
        filterButtons.enumerated().forEach { index, button in
            scrollView.addSubview(button)
            button.snp.makeConstraints { make in
                make.left.equalToSuperview().offset(10 + index * 60)
                make.width.height.equalTo(50)
                make.centerY.equalToSuperview()
            }
        }
    }
    
    @objc private func applyFilterAction(_ sender: UIButton) {
        if originalImage == nil {
            originalImage = getBackImageHandler?().image
        }
        
        guard let filterName = CIFilter.filterNames(inCategory: kCICategoryBuiltIn).first(where: { $0.hash == sender.tag }) else {
            bacckgraundImageView.image = originalImage
            showMainButtons(isHidden: false)
            return
        }
        
        guard let ciImage = CIImage(image: originalImage ?? UIImage()) else { return }
        
        let filter = CIFilter(name: filterName)
        filter?.setValue(ciImage, forKey: kCIInputImageKey)
        
        if filter?.inputKeys.contains(kCIInputIntensityKey) == true {
            filter?.setValue(0.5, forKey: kCIInputIntensityKey)
        }
        
        guard let outputImage = filter?.outputImage,
              let context = CIContext(options: nil).createCGImage(outputImage, from: outputImage.extent) else {
            return
        }
        
        bacckgraundImageView.image = UIImage(cgImage: context)
    }
    
    @objc private func button3Action() {
        updateConstraintsHandler?(false)
        self.layoutIfNeeded()
        
        drawingView = DrawingView(frame: bacckgraundImageView.frame)
        addSubview(drawingView)
        drawingView.isUserInteractionEnabled = true
        
        showMainButtons(isHidden: true)
        scrollView.showsHorizontalScrollIndicator = false
        scrollView.contentSize = CGSize(width: UIScreen.main.bounds.width, height: 60)
        addSubview(scrollView)
        scrollView.snp.makeConstraints { make in
            make.bottom.equalToSuperview().offset(-20)
            make.width.equalTo(UIScreen.main.bounds.width)
            make.height.equalTo(60)
        }
        
        let clearButton = UIButton(type: .system)
        let saveButton = UIButton(type: .system)
        clearButton.setTitle("clear", for: .normal)
        saveButton.setTitle("save", for: .normal)
        clearButton.setTitleColor(UIColor.white, for: .normal)
        saveButton.setTitleColor(UIColor.white, for: .normal)
        clearButton.titleLabel?.font = .boldSystemFont(ofSize: 18)
        saveButton.titleLabel?.font = .boldSystemFont(ofSize: 18)
        saveButton.addTarget(self, action: #selector(saveButtonAction), for: .touchUpInside)
        clearButton.addTarget(self, action: #selector(clearButtonAction), for: .touchUpInside)
        
        clearButton.backgroundColor = .black.withAlphaComponent(0.7)
        clearButton.clipsToBounds = true
        clearButton.layer.cornerRadius = 4
        clearButton.layer.borderWidth = 2
        clearButton.layer.borderColor = UIColor.white.cgColor
        
        saveButton.backgroundColor = .black.withAlphaComponent(0.7)
        saveButton.clipsToBounds = true
        saveButton.layer.cornerRadius = 4
        saveButton.layer.borderWidth = 2
        saveButton.layer.borderColor = UIColor.white.cgColor
        
        scrollView.addSubview(saveButton)
        scrollView.addSubview(clearButton)
        
        clearButton.snp.makeConstraints { make in
            make.top.bottom.equalToSuperview()
            make.leading.equalTo(self.snp.leading).inset(50)
            make.width.greaterThanOrEqualTo(50)
        }
        
        saveButton.snp.makeConstraints { make in
            make.top.bottom.equalToSuperview()
            make.trailing.equalTo(self.snp.trailing).inset(50)
            make.width.greaterThanOrEqualTo(50)
        }
    }
    
    @objc private func clearViewTapped() {
        showMainButtons(isHidden: false)
    }
    
    @objc private func clearButtonAction() {
        showMainButtons(isHidden: false)
        drawingView.removeFromSuperview()
    }
    
    @objc private func saveButtonAction() {
        let imageSize = bacckgraundImageView.bounds.size
        UIGraphicsBeginImageContextWithOptions(imageSize, false, UIScreen.main.scale)
        bacckgraundImageView.layer.render(in: UIGraphicsGetCurrentContext()!)
        drawingView.layer.render(in: UIGraphicsGetCurrentContext()!)
        let combinedImage = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()
        
        bacckgraundImageView.image = combinedImage
        originalImage = combinedImage
        showMainButtons(isHidden: false)
        drawingView.removeFromSuperview()
    }
}

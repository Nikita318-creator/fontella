//
//  ViewController.swift
//  Fonts
//
//  Created by Mikita on 7.01.25.
//

import UIKit
import SnapKit

class ViewController: UIViewController {

    let actionPanel = ActionPanelView()
    let mainWorkSpaceView = MainWorkSpaceView()
    let onboardingMainView = OnboardingMainView()
    var gradientLayer = CAGradientLayer()
    let textView = UITextView()
    var fontPickerView = UIScrollView()
    let doneButton = UIButton(type: .system)
    let helpButton = UIButton(type: .system)
    let textImageView = TextImageView()
    let backButton = UIButton(type: .system) // backButton for drafts
//    let bottomActionView = BottomActionView()
    let viewModel = MainViewModel()
    
    override func viewDidLoad() {
        super.viewDidLoad()

        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillShow), name: UIResponder.keyboardWillShowNotification, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillHide), name: UIResponder.keyboardWillHideNotification, object: nil)

        setupView()
        
        SubsManager.shared.trackFirstLaunch()
        
        InAppPurchaseManager.shared.checkSubscriptionStatus { isActive in
            SubsManager.shared.remainingTrialDays = isActive.remainingTrialDays ?? 0

            if isActive.isActive {
                SubsManager.shared.saveSubscriptionStatus(isSubscribed: true)
            } else {
                SubsManager.shared.saveSubscriptionStatus(isSubscribed: false)
            }
        }
        
//        uploadAll()//
    }
    
//    let names = [//
//        "a",
//        "b",
//        "c",
//        "d",
//        "e",
//        "f",
//        "g",
//        "h",
//        "i",
//        "j",
//        "k",
//        "l",
//        "m",
//        "n",
//        "o",
//        "p",
//        "q",
//        "r",
//        "s",
//        "t",
//        "u",
//        "v",
//        "w",
//        "x",
//        "y",
//        "z"
//    ]
//    
//    func uploadAll() {//
//        let images: [UIImage] = [
//            UIImage(named: "a5")!,
//            UIImage(named: "b5")!,
//            UIImage(named: "c5")!,
//            UIImage(named: "d5")!,
//            UIImage(named: "e5")!,
//            UIImage(named: "f5")!,
//            UIImage(named: "g5")!,
//            UIImage(named: "h5")!,
//            UIImage(named: "i5")!,
//            UIImage(named: "j5")!,
//            UIImage(named: "k5")!,
//            UIImage(named: "l5")!,
//            UIImage(named: "m5")!,
//            UIImage(named: "n5")!,
//            UIImage(named: "o5")!,
//            UIImage(named: "p5")!,
//            UIImage(named: "q5")!,
//            UIImage(named: "r5")!,
//            UIImage(named: "s5")!,
//            UIImage(named: "t5")!,
//            UIImage(named: "u5")!,
//            UIImage(named: "v5")!,
//            UIImage(named: "w5")!,
//            UIImage(named: "x5")!,
//            UIImage(named: "y5")!,
//            UIImage(named: "z5")!
//        ]
//        
//        // Начинаем загрузку первой картинки
//        uploadNextImage(images: images, index: 0)
//    }
//
//    func saveImage(imageData: Data, index: Int, images: [UIImage]) {//
//        let fileManager = FileManager.default
//        // Получаем путь для директории Documents внутри приложения
//        let documentsDirectory = fileManager.urls(for: .documentDirectory, in: .userDomainMask).first
//        if let documentsURL = documentsDirectory {
//            // Сохраняем изображение в директорию Documents
//            let fileURL = documentsURL.appendingPathComponent("\(names[index])5.jpg")
//            print("Saving image at \(fileURL)") // Логируем путь для проверки
//            do {
//                try imageData.write(to: fileURL)
//                print("Image saved successfully at \(fileURL)")
//                // После сохранения продолжаем с следующей картинки
//                uploadNextImage(images: images, index: index + 1)
//            } catch {
//                print("Error saving image: \(error)")
//            }
//        } else {
//            print("Documents directory not found")
//        }
//    }
//
//    func uploadNextImage(images: [UIImage], index: Int) {//
//        guard index < images.count else {
//            print("Все изображения загружены!")
//            return
//        }
//
//        let image = images[index]
//        
//        // Конвертируем изображение в JPEG и сжимаем
//        if let compressedImageData = compressImageToJPEG(image) {
//            saveImage(imageData: compressedImageData, index: index, images: images)
//        } else {
//            print("Ошибка при сжатии изображения.")
//        }
//    }
//
//    func compressImageToJPEG(_ image: UIImage) -> Data? {//
//        // Конвертируем изображение в JPEG с компрессией
//        return image.jpegData(compressionQuality: 0.1) // Сжимаем до 10% качества
//    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        let isFirstLaunch = UserDefaults.standard.bool(forKey: "hasLaunchedBefore")
        if !isFirstLaunch {
            // Показать онбординг
            view.addSubview(onboardingMainView)
            onboardingMainView.snp.makeConstraints { make in
                make.edges.equalTo(view.safeAreaLayoutGuide)
            }
            onboardingMainView.setup()
            UserDefaults.standard.set(true, forKey: "hasLaunchedBefore")
        }
    }
    
    private func setupView() {
        view.backgroundColor = .black
        view.addSubview(mainWorkSpaceView)
        view.addSubview(textView)
        
        mainWorkSpaceView.setup()
        mainWorkSpaceView.snp.remakeConstraints { make in
            make.edges.equalTo(view.safeAreaLayoutGuide)
        }
        
        // Настройка frame для imageView (положение и размер)
        textImageView.frame = view.bounds
        textImageView.backgroundColor = .clear
        textImageView.delegate = self
        textImageView.setup()
        textImageView.isHidden = true
//        textImageView.contentMode = .scaleAspectFit // Масштабирование изображения в пределах view
        self.view.addSubview(textImageView)
        
        actionPanel.delegate = self
        view.addSubview(actionPanel)
        actionPanel.snp.remakeConstraints { make in
            make.trailing.equalToSuperview()
            make.centerY.equalToSuperview()
            make.width.equalTo(50)
            make.height.equalToSuperview()
        }
        
        view.addSubview(doneButton)
        view.addSubview(helpButton)
        let helpIcon = UIImage(systemName: "info.circle")
        helpButton.setImage(helpIcon, for: .normal)  // Иконка вместо текста
        
        helpButton.tintColor = .white  // Устанавливаем цвет иконки
        helpButton.addTarget(self, action: #selector(handleHelpButtonTap), for: .touchUpInside)  // Действие при нажатии
                
        // Размещение кнопки по центру сверху
        helpButton.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide.snp.top).offset(10)  // Отступ сверху
            make.centerX.equalToSuperview()  // Центрируем по горизонтали
            make.width.height.equalTo(40)  // Устанавливаем размер иконки
        }
        helpButton.isHidden = true
        
        setupTextView()
        
//        view.addSubview(bottomActionView)
//        bottomActionView.snp.makeConstraints { make in
//            make.bottom.leading.trailing.equalTo(view.safeAreaLayoutGuide)
//            make.height.equalTo(70)
//        }
//        bottomActionView.backgroundColor = .clear
//        bottomActionView.setup()
//        bottomActionView.getBackImageHandler = { [weak self] in
//            self?.mainWorkSpaceView.bacckgraundImageView ?? UIImageView()
//        }
//        bottomActionView.updateConstraintsHandler = { [weak self] isOriginal in
//            guard let self = self else { return }
//            
//            if isOriginal {
//                self.bottomActionView.snp.remakeConstraints { make in
//                    make.bottom.leading.trailing.equalTo(self.view.safeAreaLayoutGuide)
//                    make.height.equalTo(70)
//                }
//            } else {
//                self.bottomActionView.snp.remakeConstraints { make in
//                    make.bottom.leading.trailing.equalTo(self.view.safeAreaLayoutGuide)
//                    make.height.equalTo(self.view.safeAreaLayoutGuide)
//                }
//            }
//        }
//        bottomActionView.approveHandler = { [weak self] approvedText in
//            guard let self = self else { return }
//            self.textView.text = "\n\n\n\n\n"
//            
//            if self.viewModel.allFontsSets.count > AIChatView.currentFontNumber {
//                self.viewModel.curentFontNumber = AIChatView.currentFontNumber
//            }
//            
//            var index = 0
//            approvedText.forEach {
//                index += 1
//                _ = self.replaceTextWithImage(self.textView, character: $0)
//                if index >= 5 && ($0 == " ") {
//                    _ = self.replaceTextWithImage(self.textView, character: "\n")
//                    index = 0
//                }
//            }
////            self.textView.text = self.textView.text?.replacingOccurrences(of: " ", with: "\n")
//            self.addText()
//        }
    }

// MARK: - setupTextView
    
    private func setupTextView() {
        textView.backgroundColor = .clear
        textView.textColor = .white
        textView.font = UIFont(name: "Avenir Next", size: 30) ?? UIFont.systemFont(ofSize: 20)
        textView.layer.cornerRadius = 15
        textView.tintColor = .black.withAlphaComponent(0.6)
        textView.layer.masksToBounds = true
        textView.isEditable = true
        textView.isSelectable = true
        textView.delegate = self
        
        textView.autocorrectionType = .no
        textView.spellCheckingType = .no
        textView.smartQuotesType = .no
        textView.smartDashesType = .no
        textView.smartInsertDeleteType = .no
        
        textView.textAlignment = .center
        let paragraphStyle = NSMutableParagraphStyle()
        paragraphStyle.alignment = .center
        paragraphStyle.lineBreakMode = .byWordWrapping
        
        // Устанавливаем стиль абзаца для текста
        let attrs: [NSAttributedString.Key: Any] = [
            .paragraphStyle: paragraphStyle,
            .font: UIFont(name: "Avenir Next", size: 30) ?? UIFont.systemFont(ofSize: 20),
            .foregroundColor: UIColor.white
        ]
        textView.typingAttributes = attrs
        
        // Вставка пустых строк для создания пространства между верхом и картинками
        let emptyLines = "\n\n\n\n\n\n" // n пустых строк
        let placeholderText = emptyLines // Не нужно текста, просто пустые строки
        
        // Устанавливаем атрибуты для центра текста
        let attributedString = NSAttributedString(string: placeholderText, attributes: attrs)
        textView.attributedText = attributedString
        addImagePicker()  // Вставка картинок, а не текста
        
        // "  " - надо чтоб текст рамкой не обрезало
        doneButton.setTitle("  " + "Done".localized() + "  ", for: .normal)
        doneButton.titleLabel?.font = UIFont.boldSystemFont(ofSize: 24) // Увеличиваем размер шрифта
        doneButton.sizeToFit() // Подстраиваем размер кнопки под текст

        // Оставляем остальные настройки стиля кнопки
        doneButton.layer.cornerRadius = doneButton.frame.height / 2 // Половина высоты/ширины, чтобы сделать круглым
        doneButton.layer.masksToBounds = true
        doneButton.layer.borderWidth = 4
        doneButton.layer.borderColor = UIColor.gray.cgColor
        doneButton.backgroundColor = UIColor.black.withAlphaComponent(0.5) // Полупрозрачный черный фон
        doneButton.frame.origin = CGPoint(x: self.view.frame.width - doneButton.frame.width - 20, y: 60) // Расположение кнопки с учетом подгонки размера
        doneButton.addTarget(self, action: #selector(doneButonTapped), for: .touchUpInside)
        
        fontPickerView.isHidden = true
        doneButton.isHidden = true
    }
    
    // MARK: - работа с клавиатура
    
    // Обработчик появления клавиатуры
    @objc func keyboardWillShow(notification: NSNotification) {
        doneButton.isHidden = false

        // Получаем фрейм клавиатуры
        if let userInfo = notification.userInfo,
           let keyboardFrame = userInfo[UIResponder.keyboardFrameEndUserInfoKey] as? CGRect {
            let keyboardHeight = keyboardFrame.height
            
            // Анимируем подъем шрифтового меню над клавиатурой
            fontPickerView.isHidden = false
            UIView.animate(withDuration: 0.3) {
                self.fontPickerView.frame.origin.y = self.view.frame.height - keyboardHeight - self.fontPickerView.frame.height - 10
            }
            
            // Анимируем подъем текстового поля
            let textViewHeight: CGFloat = self.view.frame.height - keyboardHeight - 10  // Высота textView, чтобы оно было выше клавиатуры
            let yPosition: CGFloat = 20  // Можно чуть ниже, чтобы было пространство между верхней частью экрана и текстом
            let textViewWidth: CGFloat = self.view.frame.width - 40
            let xPosition = (self.view.frame.width - textViewWidth) / 2
            
            // Обновляем фрейм textView
            self.textView.frame = CGRect(x: xPosition, y: yPosition, width: textViewWidth, height: textViewHeight)
        }
    }

    // Обработчик скрытия клавиатуры
    @objc func keyboardWillHide(notification: NSNotification) {
        // Возвращаем шрифтовое меню на место
//        UIView.animate(withDuration: 0.3) {
//            self.fontPickerView.frame.origin.y = self.view.frame.height - self.fontPickerView.frame.height - 10
//        }
        fontPickerView.isHidden = true
    }
    
    // Действие для кнопки
    @objc private func handleHelpButtonTap() {
        mainWorkSpaceView.handleHelpTap()
    }
}

// MARK: - делегат для кнопок боковый понели

extension ViewController: ActionPanelViewDelegate {
    func addText() {
        textImageView.isHidden = true
        textView.isHidden = false
        fontPickerView.isHidden = false
        textView.becomeFirstResponder()
        
        mainWorkSpaceView.hideHelpButton(hide: true)
        helpButton.isHidden = false
    }

    @objc func doneButonTapped() {
        // Скрываем клавиатуру
        textView.resignFirstResponder()
        
        // Скрываем fontPickerView и кнопку "Done"
        fontPickerView.isHidden = true
        doneButton.isHidden = true
        
        // Рендерим содержимое textView в изображение
        let textViewImage = renderTextViewToImage()
        textImageView.image = textViewImage
        textImageView.contentMode = .scaleAspectFit

        textImageView.isHidden = false
        textView.isHidden = true
        
        guard let imageToShare = renderGradientBackgroundImage() else {
            return
        }
        
        // Объединяем изображение фона и текст/картинки
        let finalImageToShare = mergeImages(background: imageToShare, overlay: textViewImage)
        DataManager.shared.updateDraft(by: DataManager.shared.currentDraftID, with: finalImageToShare)
    }
    
    func openShare() {
        // MARK: - нет подписки и уже сохранил одно фото сегодня!
        guard
            SubsManager.shared.checkOneDayLimitAfterFreeTrial() || SubsManager.shared.getSubscriptionStatus()
        else {
            showOneButtonAlert(
                title: "Sorry".localized(),
                message: "Error.Message.Limit".localized()
            ) { [weak self] in
                self?.showSubsView()
            }
            return
        }
        
        actionPanel.isHidden = true
        helpButton.isHidden = true

        // Создаем изображение из текущего экрана с сохранением всех трансформаций и положений
        UIGraphicsBeginImageContextWithOptions(view.bounds.size, false, 0)

        // Рисуем все слои текущего вида, включая все элементы на экране
        view.layer.render(in: UIGraphicsGetCurrentContext()!)

        // Получаем финальное изображение
        let finalImage = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()

        actionPanel.isHidden = false
        helpButton.isHidden = false
        
        // Создаём UIActivityViewController для обмена изображением
        let activityViewController = UIActivityViewController(
            activityItems: [finalImage],
            applicationActivities: nil
        )

        activityViewController.completionWithItemsHandler = { activityType, completed, returnedItems, error in
            // Проверяем, если действие было завершено и не является копированием в буфер обмена
            if completed && activityType != .copyToPasteboard {
                // Увеличиваем счётчик, если действие было выполнено
                SubsManager.shared.incrementSaveCount()
                SubsManager.shared.trackCurrentSaveDate()
            }

            // Закрываем activityViewController (если нужно)
            activityViewController.dismiss(animated: true, completion: nil)
        }
        
        // Для iPad нужно указать источник, иначе может быть ошибка
        if let popoverController = activityViewController.popoverPresentationController {
            popoverController.sourceView = self.view
            popoverController.sourceRect = CGRect(x: self.view.frame.size.width / 2, y: self.view.frame.size.height / 2, width: 1, height: 1)
        }
        
        // Показываем контроллер для обмена
        present(activityViewController, animated: true, completion: nil)
    }
    
    func saveToGalery() {
        // MARK: - ///нет подписки и уже сохранил одно фото сегодня!
        guard
            SubsManager.shared.checkOneDayLimitAfterFreeTrial() || SubsManager.shared.getSubscriptionStatus()
        else {
            showOneButtonAlert(
                title: "Sorry".localized(),
                message: "Error.Message.Limit".localized()
            ) { [weak self] in
                self?.showSubsView()
            }
            return
        }
        
        actionPanel.isHidden = true
        helpButton.isHidden = true

        // Создаем изображение из текущего экрана с сохранением всех трансформаций и положений
        UIGraphicsBeginImageContextWithOptions(view.bounds.size, false, 0)

        // Рисуем все слои текущего вида, включая все элементы на экране
        view.layer.render(in: UIGraphicsGetCurrentContext()!)

        // Получаем финальное изображение
        let finalImage = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()

        actionPanel.isHidden = false
        helpButton.isHidden = false
        
        // Сохраняем итоговое изображение в галерею
        if let finalImage = finalImage {
            UIImageWriteToSavedPhotosAlbum(finalImage, self, #selector(imageSavedToGallery(_:didFinishSavingWithError:contextInfo:)), nil)
        }
    }

    func showSubsView() {
        let subsView = SubsView()
        view.addSubview(subsView)
        
        // Размещаем её за пределами экрана, чтобы она могла появиться
        subsView.snp.makeConstraints { make in
            make.edges.equalToSuperview()  // Размер картинки
        }
        
        // Изначальное положение картинки - выше экрана, чтобы она могла выпрыгнуть
        subsView.transform = CGAffineTransform(translationX: 0, y: -UIScreen.main.bounds.height)
        
        // Анимация появления с выпрыгиванием и отскоком
        UIView.animate(withDuration: 1.0, delay: 0, usingSpringWithDamping: 0.7, initialSpringVelocity: 1.0, options: .curveEaseInOut, animations: {
            subsView.transform = .identity  // Снимаем трансформацию, чтобы она вернулась в исходное положение
        }, completion: { [weak self] _ in
            subsView.scrollView.scrollToBottom()
        })
    }
    
    // MARK: - рендер - для захвата изображения, фона и текста в итоговую картинку для сохранения
    
    // Функция для рендеринга содержимого textView в изображение
    func renderTextViewToImage() -> UIImage {
        guard
            !textView.isHidden,
            !textView.text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
        else {
             // Если textView скрыт, пытаемся захватить изображение из textImageView
             return textImageView.image ?? UIImage()  // Возвращаем изображение из textImageView, если оно есть
         }
        
        // Скрываем курсор
        textView.tintColor = .clear
        
        // Получаем масштаб экрана
        let scale = UIScreen.main.scale
        
        // Создаем контекст с учетом масштаба экрана
        UIGraphicsBeginImageContextWithOptions(textView.bounds.size, false, scale)
        
        // Рендерим текстовое поле в изображение, используя правильный масштаб
        textView.layer.render(in: UIGraphicsGetCurrentContext()!)
        
        // Получаем изображение из контекста
        let image = UIGraphicsGetImageFromCurrentImageContext()
        
        // Закрываем контекст
        UIGraphicsEndImageContext()
        
        // Восстанавливаем цвет курсора
        textView.tintColor = .black.withAlphaComponent(0.6)  // Или любой другой цвет для курсора
        
        return image ?? UIImage()
    }

    // Функция для объединения фона и текста в одно изображение
    func mergeImages(background: UIImage, overlay: UIImage, isToShare: Bool = false) -> UIImage {
        //        func mergeImages(background: UIImage, overlay: UIImage) -> UIImage {
        // Создаем контекст с прозрачным фоном
        UIGraphicsBeginImageContextWithOptions(background.size, false, 0)
        
        // Рисуем черный фон
        UIColor.black.setFill()  // Задаем черный цвет
        let context = UIGraphicsGetCurrentContext()
        context?.fill(CGRect(x: 0, y: 0, width: background.size.width, height: background.size.height))
        
        // Рисуем фон изображения (overlay) поверх черного фона
        background.draw(at: .zero)
        overlay.draw(in: CGRect(x: 0, y: 0, width: background.size.width, height: background.size.height))
        
        // Получаем итоговое изображение
        let finalImage = UIGraphicsGetImageFromCurrentImageContext()
        
        // Закрываем контекст
        UIGraphicsEndImageContext()
        
        // Возвращаем итоговое изображение
        return finalImage ?? background
    }


    private func renderGradientBackgroundImage() -> UIImage? {
        let size = mainWorkSpaceView.bounds.size
        
        // Создаем графический контекст
        UIGraphicsBeginImageContextWithOptions(size, false, 0)
        
        // Отрисовываем градиент на контексте
        gradientLayer.frame = CGRect(origin: .zero, size: size)
        gradientLayer.render(in: UIGraphicsGetCurrentContext()!)
        
        // Отображаем текущий фон (картинку) поверх градиента
        mainWorkSpaceView.bacckgraundImageView.layer.render(in: UIGraphicsGetCurrentContext()!)
        
        // Получаем изображение из графического контекста
        let image = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()
        
        return image
    }

    @objc private func imageSavedToGallery(_ image: UIImage, didFinishSavingWithError error: Error?, contextInfo: UnsafeRawPointer) {
        if let error = error {
            showOneButtonAlert(
                title: "Error".localized(),
                message: "Error.Message.Saving".localized() + " : \(error.localizedDescription)"
            ) { }
        } else {
            showOneButtonAlert(
                title: "Success".localized(),
                message: "Success.Message.Saving".localized()
            ) { }
            SubsManager.shared.incrementSaveCount()
            SubsManager.shared.trackCurrentSaveDate()
        }
    }
    
    func isCurrentDeviceiPad() -> Bool {
        return UIDevice.current.userInterfaceIdiom == .pad
    }
    
    func showGradientPicker() {
        let gradientPickerVC = GradientPickerViewController()
        
        if isCurrentDeviceiPad() {
            gradientPickerVC.modalPresentationStyle = .fullScreen // Устанавливаем стиль презентации на полный экран
        }
        
        gradientPickerVC.saveTappedHandler = { [weak self] gradientColors in
            guard let self else { return }
            
            gradientPickerVC.dismiss(animated: true)
            
            gradientLayer = CAGradientLayer()
            gradientLayer.frame = self.mainWorkSpaceView.bacckgraundImageView.bounds
            gradientLayer.colors = gradientColors.map { $0.cgColor }
            self.mainWorkSpaceView.bacckgraundImageView.image = nil
//            bottomActionView.originalImage = nil
//            bottomActionView.showMainButtons(isHidden: false)
            self.mainWorkSpaceView.bacckgraundImageView.layer.sublayers?.forEach { $0.removeFromSuperlayer() }
            self.mainWorkSpaceView.bacckgraundImageView.layer.addSublayer(gradientLayer)
            
            self.mainWorkSpaceView.bacckgraundImageView.image = renderGradientBackgroundImage()
//            bottomActionView.originalImage = self.mainWorkSpaceView.bacckgraundImageView.image
            self.mainWorkSpaceView.bacckgraundImageView.layer.sublayers?.forEach { $0.removeFromSuperlayer() }

            mainWorkSpaceView.hideHelpButton(hide: true)
            helpButton.isHidden = false
        }
        present(gradientPickerVC, animated: true, completion: nil)
    }
    
    func showPhotoPicker() {
        let imagePickerController = UIImagePickerController()
        imagePickerController.delegate = self
        imagePickerController.sourceType = .photoLibrary
        imagePickerController.allowsEditing = false
        imagePickerController.mediaTypes = ["public.image"]  // Только изображения (без видео)
        imagePickerController.modalPresentationStyle = .fullScreen
        present(imagePickerController, animated: true, completion: nil)
    }
    
    func openAIChat() {
        view.layoutIfNeeded()
        
        let aiChatView = AIChatView()
        aiChatView.setup()
        view.addSubview(aiChatView)
        aiChatView.snp.makeConstraints { make in
            make.edges.equalTo(view.safeAreaLayoutGuide)
        }
    }
    
    func openFilters() {
        
    }
}

// MARK: - делегат для работы с галереей

extension ViewController: UIImagePickerControllerDelegate, UINavigationControllerDelegate {
    
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        guard let selectedImage = info[.originalImage] as? UIImage else {
            return
        }

        mainWorkSpaceView.bacckgraundImageView.layer.sublayers?.forEach { $0.removeFromSuperlayer() }
        mainWorkSpaceView.bacckgraundImageView.image = selectedImage
//        bottomActionView.originalImage = selectedImage
//        bottomActionView.showMainButtons(isHidden: false)
        mainWorkSpaceView.hideHelpButton(hide: true)
        helpButton.isHidden = false
        picker.dismiss(animated: true, completion: nil)
        
        Task {
            DataManager.shared.saveDraft(image: selectedImage)
        }
    }
    
    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        picker.dismiss(animated: true, completion: nil)
    }
}

// MARK: - делегат для текст вью

extension ViewController: UITextViewDelegate {
    
    func textView(_ textView: UITextView, shouldChangeTextIn range: NSRange, replacementText text: String) -> Bool {
        let paragraphStyle = NSMutableParagraphStyle()
        paragraphStyle.alignment = .center
        let attributes: [NSAttributedString.Key: Any] = [
            .paragraphStyle: paragraphStyle,
            .font: UIFont(name: "Avenir Next", size: 30) ?? UIFont.systemFont(ofSize: 20),
            .foregroundColor: UIColor.white
        ]
        self.textView.typingAttributes = attributes
        
        if text.count > 1 {
            text.forEach {
                replaceTextWithImage(textView, character: $0)
            }
            return false
        }
        
        if let character = text.first {
            return replaceTextWithImage(textView, character: character)
        }
        
        return true
    }
    
    func replaceTextWithImage(_ textView: UITextView, character: Character) -> Bool {
        if character == "\n" {
            // Получаем текущую позицию курсора
            let cursorPosition = textView.selectedRange.location
            
            // Получаем текущий атрибутированный текст
            let currentText = textView.attributedText.mutableCopy() as! NSMutableAttributedString
            
            // Вставляем символ новой строки как обычный атрибутированный текст
            let newline = NSAttributedString(string: "\n")
            currentText.insert(newline, at: cursorPosition)
            
            // Обновляем textView с новым атрибутированным текстом
            textView.attributedText = currentText
            
            // Восстанавливаем курсор в следующую позицию
            textView.selectedRange = NSRange(location: cursorPosition + newline.length, length: 0)
            
            return true
        }
        
        if let image = getImageForCharacter(character) {
            let cursorPosition = textView.selectedRange.location
            
            // Создаём кастомный NSTextAttachment с закруглёнными углами
            let attachment = RoundedImageAttachment()
            attachment.textChar = character
            attachment.image = image
            var fixedSize = CGSize(width: 30, height: 30)
            if isCurrentDeviceiPad() {
                fixedSize = CGSize(width: 45, height: 45)
            }
            attachment.bounds = CGRect(origin: .zero, size: fixedSize)
            
            let attributedString = NSAttributedString(attachment: attachment)
            
            let paragraphStyle = NSMutableParagraphStyle()
            paragraphStyle.alignment = .center
            
            let attributes: [NSAttributedString.Key: Any] = [
                .paragraphStyle: paragraphStyle,
                .font: UIFont(name: "Avenir Next", size: 30) ?? UIFont.systemFont(ofSize: 20),
                .foregroundColor: UIColor.white
            ]
            
            let centeredAttributedString = NSAttributedString(string: " ", attributes: attributes)
            
            let currentText = textView.attributedText.mutableCopy() as! NSMutableAttributedString
            currentText.insert(centeredAttributedString, at: cursorPosition)
            currentText.insert(attributedString, at: cursorPosition + centeredAttributedString.length)
            
            textView.attributedText = currentText
            textView.selectedRange = NSRange(location: cursorPosition + centeredAttributedString.length + attributedString.length, length: 0)
            
            return false
        } else {
            return true
        }
    }
    
    // MARK: - добавляет скролл с доступными шрифтами
    
    func addImagePicker() {
        fontPickerView = UIScrollView()
        
        // Помещаем меню прямо над клавиатурой
        fontPickerView.frame = CGRect(x: 0, y: self.view.frame.height - 250, width: self.view.frame.width, height: 50)
        fontPickerView.backgroundColor = .clear // UIColor.white.withAlphaComponent(0.8)
        
        var xPosition: CGFloat = 10
        let buttonWidth: CGFloat = 50
        
        for (index, imageName) in viewModel.imageNames.enumerated() {
            let button = UIButton(frame: CGRect(x: xPosition, y: 0, width: buttonWidth, height: 50))
            let image = imageName
            button.setImage(UIImage(named: image), for: .normal)
            
            button.layer.borderColor = UIColor.gray.cgColor
            button.layer.borderWidth = 4.0 // Толщина рамки
            button.layer.cornerRadius = 10.0 // Радиус закругления углов
            button.layer.masksToBounds = true
            
            // Проверяем, если текущий индекс совпадает с выбранным шрифтом, ставим синюю рамку
            if index == viewModel.curentFontNumber {
                button.layer.borderColor = UIColor.systemBlue.cgColor
            }
            
            button.addTarget(self, action: #selector(imageSelected), for: .touchUpInside)
            fontPickerView.addSubview(button)
            
            xPosition += buttonWidth + 10
            
            if viewModel.proSets.contains(index) {
                let starImageView = UIImageView(image: UIImage(systemName: "star.fill"))
                starImageView.frame = CGRect(x: button.frame.width - 20, y: 5, width: 15, height: 15)
                starImageView.tintColor = .systemYellow
                starImageView.contentMode = .scaleAspectFit
                button.addSubview(starImageView)
            }
        }
        
        fontPickerView.contentSize = CGSize(width: xPosition, height: 50)
        
        // Добавляем шрифтовое меню в иерархию представлений
        self.view.addSubview(fontPickerView)
    }

    // MARK: - меняет выбранный шрифт
    
    @objc func imageSelected(sender: UIButton) {
        // Определяем индекс выбранной кнопки
        guard let selectedIndex = fontPickerView.subviews.firstIndex(of: sender) else { return }
        
        // MARK: - нет подписки и содержит PRO content!
        if viewModel.proSets.contains(selectedIndex) && !SubsManager.shared.getSubscriptionStatus() {
            doneButonTapped()
            showOneButtonAlert(
                title: "Sorry".localized(),
                message: "Error.Message.ProContent".localized()
            ) { [weak self] in
                self?.showSubsView()
            }
            return
        }
        
        // Сначала сбрасываем все кнопки в серый цвет
        fontPickerView.subviews.forEach { subview in
            if let button = subview as? UIButton {
                button.layer.borderColor = UIColor.gray.cgColor // Серый цвет для невыбранных
            }
        }
        
        // Обновляем номер текущего шрифта в viewModel
        viewModel.curentFontNumber = selectedIndex
        
        // Выбираем текущую кнопку и меняем её рамку на синюю
        sender.layer.borderColor = UIColor.systemBlue.cgColor // Системный синий для выбранной кнопки
    }
    
    // MARK: - подменяет букву картинкой которая ей соответствует в текущем выбранном шрифте
    
    // Отображение картинок в зависимости от введенного символа
    func getImageForCharacter(_ character: Character) -> UIImage? {
        let alphabet = viewModel.curentFontsSet

        let lowercasedChar = Character(character.lowercased())
        
        if let mappedChar = viewModel.characterMap[lowercasedChar],
           let index = "abcdefghijklmnopqrstuvwxyz".firstIndex(of: mappedChar) {
            
            let position = "abcdefghijklmnopqrstuvwxyz".distance(from: "abcdefghijklmnopqrstuvwxyz".startIndex, to: index)
            return UIImage(named: alphabet[position])
        }
        
        if character == " " {
            return UIImage()
        }
        
        return nil
    }
}

extension ViewController: TextImageViewDelegate {
    
    // MARK: - по тапу на текст возвращаемся к редактированию
    
    func handleTap() {
        addText()
    }
    
    func handleDeleted() {
        textImageView.image = nil
        
        let paragraphStyle = NSMutableParagraphStyle()
        paragraphStyle.alignment = .center
        paragraphStyle.lineBreakMode = .byWordWrapping
        
        // Устанавливаем стиль абзаца для текста
        let attrs: [NSAttributedString.Key: Any] = [
            .paragraphStyle: paragraphStyle,
            .font: UIFont(name: "Avenir Next", size: 30) ?? UIFont.systemFont(ofSize: 20), // Устанавливаем тот же шрифт в атрибуты
            .foregroundColor: UIColor.white
        ]
        textView.typingAttributes = attrs
        
        let emptyLines = "\n\n\n\n\n\n" // n пустых строк
        let placeholderText = emptyLines // Не нужно текста, просто пустые строки
        
        // Устанавливаем атрибуты для центра текста
        let attributedString = NSAttributedString(string: placeholderText, attributes: attrs)
        textView.attributedText = attributedString
    }
    
    // MARK: - was opend from DRAFTS
    
    func setFromDrafts(image: UIImage?) {
        mainWorkSpaceView.bacckgraundImageView.layer.sublayers?.forEach { $0.removeFromSuperlayer() }
        mainWorkSpaceView.bacckgraundImageView.image = image
//        bottomActionView.originalImage = image
//        bottomActionView.showMainButtons(isHidden: false)
        mainWorkSpaceView.hideHelpButton(hide: true)
        helpButton.isHidden = false
        
        backButton.setTitle("Back".localized(), for: .normal)
        backButton.titleLabel?.font = UIFont.systemFont(ofSize: 20)
        backButton.addTarget(self, action: #selector(backButtonTapped), for: .touchUpInside)
        
        // Настроим AutoLayout
        backButton.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(backButton)
        
        // Устанавливаем constraints для кнопки
        NSLayoutConstraint.activate([
            backButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            backButton.topAnchor.constraint(equalTo: view.topAnchor, constant: 40) // или любой другой отступ
        ])
    }

    // Обработчик нажатия на кнопку
    @objc func backButtonTapped() {
        // Вернуться на предыдущий экран или закрыть текущий
        dismiss(animated: true, completion: nil)  // или какой-то другой способ закрытия
    }
}

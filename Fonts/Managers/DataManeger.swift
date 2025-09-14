//
//  DataManeger.swift
//  Fonts
//
//  Created by Mikita on 10.01.25.
//

import UIKit

class DataManager {
    
    static let shared = DataManager()
    
    private let draftsKey = "drafts"
    private init() {}
    
    var currentDraftID = ""
    
    // Сохранить один черновик
    func saveDraft(image: UIImage) {
        var drafts = getDrafts()
        
        // Генерация уникального ID для нового черновика
        let draftId = UUID().uuidString
        currentDraftID = draftId
        let draft = DraftModel(id: draftId, image: image, date: getCurrentDate())
        
        // Добавляем новый черновик
        drafts.append(draft)
        
        // Проверяем количество черновиков
        if drafts.count > 7 {
            drafts.sort { $0.date < $1.date } // Сортируем по дате
            drafts.removeFirst() // Удаляем самый старый
        }
        
        // Сохраняем обновленный список
        saveDrafts(drafts)
    }
    
    // Обновить черновик по ID
    func updateDraft(by id: String, with image: UIImage) {
        let drafts = getDrafts()
        
        // Находим черновик по ID
        if let index = drafts.firstIndex(where: { $0.id == id }) {
            drafts[index].image = image
            drafts[index].date = getCurrentDate() // Обновляем дату
        }
        
        // Сохраняем обновленный список
        saveDrafts(drafts)
    }
    
    // Получить все черновики
    func getDrafts() -> [DraftModel] {
        return loadDrafts()
    }
    
    // Вспомогательные методы
    private func saveDrafts(_ drafts: [DraftModel]) {
        let dataToSave = drafts.map { ["id": $0.id, "imageData": $0.image?.pngData() ?? Data(), "date": $0.date] }
        UserDefaults.standard.set(dataToSave, forKey: draftsKey)
    }
    
    private func loadDrafts() -> [DraftModel] {
        let savedData = UserDefaults.standard.array(forKey: draftsKey) as? [[String: Any]] ?? []
        
        let sortedData = savedData.sorted {
            guard let date1 = $0["date"] as? String, let date2 = $1["date"] as? String else { return false }
            return date1 > date2  // Сортируем по убыванию даты
        }
        
        return sortedData.compactMap {
            guard let id = $0["id"] as? String,
                  let imageData = $0["imageData"] as? Data,
                  let date = $0["date"] as? String,
                  let image = UIImage(data: imageData) else { return nil }
            return DraftModel(id: id, image: image, date: date)
        }
    }
    
    private func getCurrentDate() -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
        return formatter.string(from: Date())
    }
}

//
//  SubsManager.swift
//  Fontella
//
//  Created by Mikita on 11.01.25.
//

import UIKit

class SubsManager {
    static let shared = SubsManager()
    
    private let subscriptionKey = "isSubscribed"
    private let firstLaunchKey = "firstLaunchDate" // Для хранения даты первого запуска
    private let saveCountKey = "saveCount" // Для хранения количества сохранений
    
    private let lastFreeSaveKey = "lastFreeSaveDate"
    private let freeSaveInterval: TimeInterval = 24 * 60 * 60 // 24 часа в секундах

    var isYearlyPlan: Bool = true
    var remainingTrialDays = 0
    
    private init() {}
    
    // MARK: - Save/Load Subscription Status
    
    func saveSubscriptionStatus(isSubscribed: Bool) {
        UserDefaults.standard.set(isSubscribed, forKey: subscriptionKey)
        NotificationCenter.default.post(name: .subscriptionStatusChanged, object: nil, userInfo: ["isSubscribed": isSubscribed])
    }
    
    func getSubscriptionStatus() -> Bool {
        return UserDefaults.standard.bool(forKey: subscriptionKey)
    }
    
    // MARK: - Track Save Count
    
    func incrementSaveCount() {
        var saveCount = UserDefaults.standard.integer(forKey: saveCountKey)
        saveCount += 1
        UserDefaults.standard.set(saveCount, forKey: saveCountKey)
    }
    
    // MARK: - Track First Launch
    
    func trackFirstLaunch() {
        // Если дата первого запуска ещё не сохранена, сохраняем её
        if UserDefaults.standard.object(forKey: firstLaunchKey) == nil {
            UserDefaults.standard.set(Date(), forKey: firstLaunchKey)
        }
    }
    
    func checkOneDayLimitAfterFreeTrial() -> Bool {
        let userDefaults = UserDefaults.standard
        if let lastFreeSaveDate = userDefaults.object(forKey: lastFreeSaveKey) as? Date {
            let currentDate = Date()
            let timeIntervalSinceLastFreeSave = currentDate.timeIntervalSince(lastFreeSaveDate)
            
            // Если прошло меньше 24 часов с последнего бесплатного сохранения, возвращаем false
            if timeIntervalSinceLastFreeSave < freeSaveInterval {
                return false
            }
        }
        
        // Если прошло больше 24 часов или бесплатное сохранение ещё не было, возвращаем true
        return true
    }
    
    func trackCurrentSaveDate() {
        // Сохраняем текущую дату как дату последнего сохранения
        UserDefaults.standard.set(Date(), forKey: lastFreeSaveKey)
    }
}


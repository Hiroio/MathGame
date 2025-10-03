//
//  AchievementViewModel.swift
//  MathQuest
//
//  Created by Vladuslav on 28.05.2025.
//
import Foundation
import CoreData

class AchievementsViewModel: ObservableObject {
    @Published var achievements: [Achievement] = []
    @Published var balance: Int64 = 0
    @Published var lastUnlocked: (id: Int, reward: Int32)? = nil
    
    private let coreDataManager = CoreDataManager.shared
    private var userProfile: UserProfile?
    
    init() {
        loadJSON()
        loadUserProfile()
    }
    
    // MARK: - JSON
    func loadJSON() {
        // Назва файла має відповідати тому, що в bundle (у твоєму View ти шукав "achievementsData")
        let fileName = "achievementsData"
        guard let url = Bundle.main.url(forResource: fileName, withExtension: "json") else {
            print("❌ Не знайдено JSON-файл \(fileName).json")
            return
        }
        do {
            let data = try Data(contentsOf: url)
            let decoded = try JSONDecoder().decode([Achievement].self, from: data)
            DispatchQueue.main.async {
                self.achievements = decoded
                self.checkAllAchievements()
            }
            print("✅ Завантажено \(decoded.count) досягнень")
        } catch {
            print("❌ Помилка декодування: \(error)")
        }
    }
    
    // MARK: - Core Data профіль
    func loadUserProfile() {
        let request: NSFetchRequest<UserProfile> = UserProfile.fetchRequest()
        do {
            if let profile = try coreDataManager.context.fetch(request).first {
                self.userProfile = profile
                DispatchQueue.main.async { self.balance = Int64(profile.balance) }
            } else {
                // Створюємо новий профіль
                let profile = UserProfile(context: coreDataManager.context)
                profile.balance = 0
                profile.achievements = try? JSONEncoder().encode([Int: Date]()) // порожній словник
                try coreDataManager.context.save()
                self.userProfile = profile
                DispatchQueue.main.async { self.balance = 0 }
            }
        } catch {
            print("❌ Помилка завантаження UserProfile: \(error)")
        }
    }
    
    // MARK: - Перевірки / доступ до даних
    func isUnlocked(id: Int) -> Bool {
        guard let profile = userProfile else { return false }
        return profile.achievementsDict.keys.contains(id)
    }
    
    func unlockedDate(id: Int) -> Date? {
        guard let profile = userProfile else { return nil }
        return profile.achievementsDict[id]
    }
    
    // MARK: - Відкриття ачивки
    func unlockAchievement(id: Int) {
        guard let profile = userProfile else { return }
        // Перевірка чи вже відкрита
        if profile.achievementsDict.keys.contains(id) { return }
        
        var dict = profile.achievementsDict
        
        dict[id] = Date()
        profile.achievementsDict = dict
        
        // Оновлюємо баланс
        profile.balance += Int32(achievements[id].reward)
        
        do {
            try coreDataManager.context.save()
            DispatchQueue.main.async {
                self.balance = Int64(profile.balance)
                self.lastUnlocked = (id: id, reward: Int32(self.achievements[id].reward))
            }
        } catch {
            print("❌ Помилка збереження при unlock: \(error)")
        }
    }
    
    // MARK: - Автоматична перевірка всіх умов (викликай після оновлення статистики)
    func checkAllAchievements() {
        guard let profile = userProfile else { return }
        
        let mapCompleted = Int(profile.MapStarsDict.keys.count)
        let mapStars = Int(profile.MapStarsDict.values.reduce(0, +))
        let timeSpent = profile.timeSpent
        let tetrisCompleted = Int(profile.tetrisCompleted)
        let tetrisRecord = Int(profile.tetrisRecord)
        let duelWin = Int(profile.duelWin)
        let duelAttack = Int(profile.duelAnswered)
        for ach in achievements {
            let id = ach.id
            if isUnlocked(id: id) { continue }
            var shouldUnlock = false

            switch id {
            // --- Карта ---
            case 0: shouldUnlock = mapCompleted >= 1
            case 1: shouldUnlock = mapCompleted >= 5
            case 2: shouldUnlock = mapCompleted >= 9
            case 3: shouldUnlock = mapCompleted >= 10

            case 4: shouldUnlock = mapStars >= 1
            case 5: shouldUnlock = mapStars >= 5
            case 6: shouldUnlock = mapStars >= 10
            case 7: shouldUnlock = (mapStars >= 20)
            case 8: shouldUnlock = (mapStars >= 30)
            case 9: shouldUnlock = (mapStars >= 40)
            case 10: shouldUnlock = (mapStars >= 50)

            // --- Час гри ---
            case 11: shouldUnlock = timeSpent >= 60 * 30          // 30 хв
            case 12: shouldUnlock = timeSpent >= 60 * 60          // 1 год
            case 13: shouldUnlock = timeSpent >= 60 * 60 * 2
            case 14: shouldUnlock = timeSpent >= 60 * 60 * 3
            case 15: shouldUnlock = timeSpent >= 60 * 60 * 5
            case 16: shouldUnlock = timeSpent >= 60 * 60 * 10
            case 17: shouldUnlock = timeSpent >= 60 * 60 * 15
            case 18: shouldUnlock = timeSpent >= 60 * 60 * 20     // 20 год

            // --- Тетріс ---
            case 19: shouldUnlock = tetrisRecord >= 10
            case 20: shouldUnlock = tetrisRecord >= 30
            case 21: shouldUnlock = tetrisRecord >= 60
            case 22: shouldUnlock = tetrisRecord >= 100

            case 23: shouldUnlock = tetrisCompleted >= 1
            case 24: shouldUnlock = tetrisCompleted >= 10
            case 25: shouldUnlock = tetrisCompleted >= 50

            // --- Дуель ---
            case 26: shouldUnlock = duelWin >= 1
            case 27: shouldUnlock = duelWin >= 10
            case 28: shouldUnlock = duelWin >= 50
            case 29: shouldUnlock = duelWin >= 100

            case 30: shouldUnlock = duelAttack >= 1
            case 31: shouldUnlock = duelAttack >= 100
            case 32: shouldUnlock = duelAttack >= 1000

            default: shouldUnlock = false
            }

            if shouldUnlock {
                unlockAchievement(id: id)
            }
        }

    }
}

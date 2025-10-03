//
//  Achievements.swift
//  MathQuest
//
//  Created by Vladuslav on 28.05.2025.
//

import SwiftUI

struct AchievementOld: Identifiable {
    let id = UUID()
    let title: String
    let description: String
    let imageName: String
    let isCompleted: Bool
    let dateCompleted: Date?
}

struct Achievement: Identifiable, Codable {
    let id: Int
    let title: String
    let description: String
    let imageName: String
    let reward: Int
}







class AchievementsLoader {
    static func loadAchievements() -> [Achievement] {
        guard let url = Bundle.main.url(forResource: "achievements", withExtension: "json"),
              let data = try? Data(contentsOf: url),
              let achievements = try? JSONDecoder().decode([Achievement].self, from: data) else {
            return []
        }
        return achievements
    }
}


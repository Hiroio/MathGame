//
//  LevelData.swift
//  MathQuest
//
//  Created by Vladuslav on 08.05.2025.
//

import SwiftUI

struct LevelData: Identifiable {
    let id = UUID()
    let number: Int
    let stars: Int
    let title: String
    let questionFile: String
    let starsRequired: Int
    let description: String
    let position: CGPoint
    let background: String
    let colorTheme: Color
}

struct QuestionSet: Codable {
    let questions: [String]
    let options: [[String]]
    let answers: [String]
}

struct ResultEntry: Identifiable {
    let id = UUID()
    let question: String
    let isCorrect: Bool
}

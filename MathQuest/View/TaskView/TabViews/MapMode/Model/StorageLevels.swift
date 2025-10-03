//
//  LevelData.swift
//  MathQuest
//
//  Created by Vladuslav on 11.05.2025.
//

import Foundation
import SwiftUI

struct StorageLevels {
//    ####1 LEVEL####
    static let firstLevel = LevelData(
        number: 1,
        stars: 0,
        title: "Арифметика",
        questionFile: "Level1",
        starsRequired: 0,
        description: "Вивчай дії з числами: додавання, віднімання, множення та дужки.",
        position: CGPoint(x: 320, y: 0),
        background: "Level1",
        colorTheme: .green
    )
//    ####2 LEVEL####
    static let secondLevel = LevelData(
        number: 2,
        stars: 0,
        title: "Арифметика",
        questionFile: "Level2",
        starsRequired: 0,
        description: "Вивчай дії з числами: додавання, віднімання, множення та дужки.",
        position: CGPoint(x: 340, y: 0),
        background: "Level2",
        colorTheme: .green
    )
//    ####3 LEVEL####
    static let thirdLevel = LevelData(
        number: 3,
        stars: 0,
        title: "Арифметика",
        questionFile: "Level3",
        starsRequired: 0,
        description: "Вивчай дії з числами: додавання, віднімання, множення та дужки.",
        position: CGPoint(x: 290, y: 0),
        background: "Level3",
        colorTheme: .blue
    )
//    ####4 LEVEL####
    static let forthLevel = LevelData(
        number: 4,
        stars: 0,
        title: "Арифметика",
        questionFile: "Level4",
        starsRequired: 0,
        description: "Вивчай дії з числами: додавання, віднімання, множення та дужки.",
        position: CGPoint(x: 250, y: 0),
        background: "Level4",
        colorTheme: .green
    )
//    ####5 LEVEL####
    static let fifthLevel = LevelData(
        number: 5,
        stars: 0,
        title: "Арифметика",
        questionFile: "Level5",
        starsRequired: 0,
        description: "Вивчай дії з числами: додавання, віднімання, множення та дужки.",
        position: CGPoint(x: 160, y: -30),
        background: "Level5",
        colorTheme: .blue
    )
//    ####6 LEVEL####
    static let sixthLevel = LevelData(
        number: 6,
        stars: 0,
        title: "Арифметика",
        questionFile: "Level6",
        starsRequired: 0,
        description: "Вивчай дії з числами: додавання, віднімання, множення та дужки.",
        position: CGPoint(x: 250, y: -30),
        background: "Level6",
        colorTheme: .orange
    )
//    ####7 LEVEL####
    static let seventhLevel = LevelData(
        number: 7,
        stars: 0,
        title: "Арифметика",
        questionFile: "Level7",
        starsRequired: 0,
        description: "Вивчай дії з числами: додавання, віднімання, множення та дужки.",
        position: CGPoint(x: 190, y: -10),
        background: "Level7",
        colorTheme: .orange
    )
//    ####8 LEVEL####
    static let eighthLevel = LevelData(
        number: 8,
        stars: 0,
        title: "Арифметика",
        questionFile: "Level8",
        starsRequired: 0,
        description: "Вивчай дії з числами: додавання, віднімання, множення та дужки.",
        position: CGPoint(x: 220, y: 0),
        background: "Level8",
        colorTheme: .orange
    )
//    ####9 LEVEL####
    static let ninthLevel = LevelData(
        number: 9,
        stars: 0,
        title: "Арифметика",
        questionFile: "Level9",
        starsRequired: 0,
        description: "Вивчай дії з числами: додавання, віднімання, множення та дужки.",
        position: CGPoint(x: 280, y: 0),
        background: "Level9",
        colorTheme: .orange
    )
//    ####10 LEVEL####
    static let tenthLevel = LevelData(
        number: 10,
        stars: 0,
        title: "Арифметика",
        questionFile: "Level10",
        starsRequired: 0,
        description: "Вивчай дії з числами: додавання, віднімання, множення та дужки.",
        position: CGPoint(x: 270, y: 20),
        background: "Level10",
        colorTheme: .orange
    )
    
    static let allLevels: [LevelData] = [firstLevel, secondLevel, thirdLevel, forthLevel, fifthLevel, sixthLevel, seventhLevel, eighthLevel, ninthLevel, tenthLevel]
}



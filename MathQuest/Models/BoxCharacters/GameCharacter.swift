//
//  GameCharacter.swift
//  MathQuest
//
//  Created by Vladuslav on 13.09.2025.
//

import SwiftUI

struct GameCharacter: Identifiable, Hashable {
    let id = UUID()
    let name: String
    let imageName: String
    let backgroundColor: Color
    let rarity: Rarity
    let boxType: String
}

enum Rarity: String, CaseIterable {
    case common = "Common", rare = "Rare", epic = "Epic", legendary = "Legendary"
    
    var color: Color {
        switch self {
        case .common: return .gray
        case .rare: return .blue
        case .epic: return .purple
        case .legendary: return .yellow
        }
    }
}


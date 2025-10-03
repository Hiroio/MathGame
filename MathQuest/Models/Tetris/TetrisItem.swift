//
//  ExampleItem.swift
//  MathQuest
//
//  Created by Vladuslav on 13.08.2025.
//

import SwiftUI

struct TetrisItem: Identifiable{
    let id = UUID()
    let text: String
    let answer: Int
    var positionY: CGFloat
    var positionX: CGFloat
    var color: Color
}

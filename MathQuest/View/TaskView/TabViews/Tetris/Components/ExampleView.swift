//
//  ExampleView.swift
//  MathQuest
//
//  Created by Vladuslav on 14.08.2025.
//

import SwiftUI

struct ExampleView: View {
    let example: TetrisItem
    var body: some View {
        Text(example.text)
            .font(.custom("Press Start 2P", size: 20))
            .foregroundStyle(.white)
            .drawingGroup()
            .shadow(radius: 0, x: 3, y: 2)
            .padding(8)
            .background(example.color)
            .border(.blue, width: 1)
            .cornerRadius(10)
            .position(x: example.positionX, y: example.positionY)
    }
}


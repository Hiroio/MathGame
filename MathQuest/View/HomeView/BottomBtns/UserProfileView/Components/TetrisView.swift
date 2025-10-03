//
//  TetrisView.swift
//  MathQuest
//
//  Created by Vladuslav on 19.09.2025.
//

import SwiftUI

struct TetrisView: View {
    let tetrisCompleted: Int32
    let tetrisCorrect: Int32
    let tetrisIncorrect: Int32
    let tetrisRecord: Int32
    var body: some View {
        VStack(spacing: 15){
            Text("Tetris Stats.")
                .font(.custom("Press Start 2P", size: 26))
                .foregroundStyle(.black.opacity(0.5))
            
            VStack(spacing: 5){
                Text("Total Played: \(tetrisCompleted)")
                
                Text("Correct answers: \(tetrisCorrect)")
                
                Text("Incorrect answers: \(tetrisIncorrect)")
                
                Text("Record: \(tetrisRecord)")
            }
            .font(.custom("Press Start 2P", size: 14))
            
        }
    }
}

#Preview {
    TetrisView(tetrisCompleted: 3, tetrisCorrect: 4, tetrisIncorrect: 2, tetrisRecord: 3)
}

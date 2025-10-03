//
//  GameOverView.swift
//  MathQuest
//
//  Created by Vladuslav on 14.08.2025.
//

import SwiftUI

struct GameOverView: View {
    let score: Int
    var onRestart: () -> Void
    var onMenu: () -> Void
    var body: some View {
        VStack(spacing: 20){
            Text("GAME OVER👾")
                .font(.custom("Press Start 2P", size: 34))
                .foregroundColor(.white)
            
            Text("Score: \(score)")
                .font(.custom("Press Start 2P", size: 34))
                .foregroundColor(.white)
            
            Button("Restart"){
                onRestart()
            }
            .font(.custom("Press Start 2P", size: 34))
            .padding()
            .background(.green.opacity(0.7))
            .cornerRadius(12)
            .foregroundStyle(.white)
            
            Button("Menu"){
                onMenu()
            }
            .font(.custom("Press Start 2P", size: 34))
            .padding()
            .background(.green.opacity(0.7))
            .cornerRadius(12)
            .foregroundStyle(.white)
        }
        .padding()
        .background(.blue.opacity(0.3))
        .cornerRadius(30)
    }
}


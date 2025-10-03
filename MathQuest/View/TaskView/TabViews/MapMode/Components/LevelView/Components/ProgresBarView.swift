//
//  ProgresBarView.swift
//  MathQuest
//
//  Created by Vladuslav on 27.05.2025.
//

import SwiftUI

struct ProgresBarView: View {
    let colorTheme: Color
    let currentQuestionIndex: Int
    var body: some View {
        HStack{
            Image(systemName: "gamecontroller.fill")
                .font(.title2)
                .foregroundStyle(colorTheme.mix(with: .black, by: 0.5))
                .padding(5)
            ProgressView(value: Double(currentQuestionIndex),
                         total: 3.0)
            .accentColor(colorTheme.mix(with: .black, by: 0.4))
            
            Text("\(currentQuestionIndex + 1) / 3")
                .font(.headline)
                .foregroundStyle(colorTheme.mix(with: .black, by: 0.5))
                .padding(5)
        }
        .padding(5)
        .background(
            RoundedRectangle(cornerRadius: 30)
                .stroke(colorTheme.mix(with: .black, by: 0.5), lineWidth: 3)
        )
    }
}

#Preview{
    LevelView(viewModel: LevelLogic(level: StorageLevels.firstLevel))
}

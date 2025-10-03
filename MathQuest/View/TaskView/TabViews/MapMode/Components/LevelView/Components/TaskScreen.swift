//
//  TaskScreen.swift
//  MathQuest
//
//  Created by Vladuslav on 16.09.2025.
//

import SwiftUI

struct TaskScreen: View {
    
    let colorTheme: Color
    let currentTask: Int
    let currentQuestion: String
    var body: some View {
        
        
        VStack{
            Text("Завдання \(currentTask + 1) з 3")
                .font(.custom("Press Start 2P", size: 13))
                .foregroundStyle(colorTheme.mix(with: .black, by: 0.7))
                .padding()
            //                MARK: TASK SCREEN
            
            
            HStack{
                Spacer()
                Text(currentQuestion)
                    .font(.custom("Press Start 2P", size: 17))
                    .foregroundStyle(colorTheme.mix(with: .black, by: 0.7))
                    .multilineTextAlignment(.center)
                    .frame(height: 150)
                    .padding()
                Spacer()
            }
            .background(colorTheme.mix(with: .white, by: 0.4).opacity(0.4))
            .cornerRadius(30)
            .overlay(
                RoundedRectangle(cornerRadius: 30)
                    .stroke(colorTheme.mix(with: .black, by: 0.5), lineWidth: 3)
            )
        }
    }
}

#Preview {
    TaskScreen(colorTheme: .green, currentTask: 1, currentQuestion: "hello")
}

//
//  MapStats.swift
//  MathQuest
//
//  Created by Vladuslav on 19.09.2025.
//

import SwiftUI

struct MapStats: View {
    let mapCompleted: Int32
    let mapCorrect: Int32
    let mapIncorrect: Int32
    let mapStars: Int
    var body: some View {
        VStack(spacing: 15){
            Text("Map Stats.")
                .font(.custom("Press Start 2P", size: 26))
                .foregroundStyle(.black.opacity(0.5))
            
            VStack(spacing: 5){
                Text("Cmpleted levels: \(mapCompleted)")
                
                Text("Correct answers: \(mapCorrect)")
                
                Text("Incorrect answers: \(mapIncorrect)")
                
                Text("Tottal stars: \(mapStars)")
            }
            .font(.custom("Press Start 2P", size: 14))
            
        }
    }
}

#Preview {
    MapStats(mapCompleted: 1, mapCorrect: 2, mapIncorrect: 4, mapStars: 3)
}

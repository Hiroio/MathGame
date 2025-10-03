//
//  DuelStats.swift
//  MathQuest
//
//  Created by Vladuslav on 30.09.2025.
//

import SwiftUI

struct DuelStats: View {
    let duelCount: Int32
    let duelLose: Int32
    let duelWin: Int32
    let duelBalance: Int32
    let duelAnswered: Int32
    var body: some View {
        VStack(spacing: 15){
            Text("Duel stats.")
                .font(.custom("Press Start 2P", size: 26))
                .foregroundStyle(.black.opacity(0.5))
            
            VStack(spacing: 5){
                Text("Total duels: \(duelCount)")
                
                Text("Duel wins: \(duelWin)")
                
                Text("Duel loses: \(duelLose)")
                
                Text("Attack answered: \(duelAnswered)")
                HStack{
                    Spacer()
                    Text("Money Earned:")
                    Text("\(duelBalance)")
                        .foregroundStyle(.yellow.mix(with: .black, by: 0.1))
                    Image("Coin")
                    Spacer()
                }
                
            }
            .font(.custom("Press Start 2P", size: 14))
            
        }
    }
}

#Preview {
    DuelStats(duelCount: 2, duelLose: 1, duelWin: 1, duelBalance: 132, duelAnswered: 6)
}

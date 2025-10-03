//
//  LevelButton.swift
//  MathQuest
//
//  Created by Vladuslav on 07.05.2025.
//

import SwiftUI

struct LevelButton: View {
    let level: LevelData
    let stars: Int
    let onTap: () -> Void
    

    var body: some View {
        Button{
            onTap()
        } label:{
            ZStack {
                VStack{
                    ZStack{
                        Circle()
                            .fill(.white.mix(with: .gray, by: 0.3).opacity(0.9))
                            .frame(width: 50, height: 50)
                            .clipShape(Circle())
                            .overlay(Circle().stroke(.green.mix(with: .black, by: 0.3), lineWidth: 5))
                            .shadow(radius: 3)
                        Text("\(level.number)")
                            .font(.custom("Press Start 2P", size: 13))
                            .foregroundColor(.black.mix(with: .green, by: 0.4))
                            .shadow(radius: 2)
                    }
                }
                HStack{
                    ForEach(0..<3){ i in
                        Image(systemName: i < stars ? "star.fill" : "star")
                            .foregroundStyle(i < stars ? .yellow : .black)
                            .frame(width: 15, height: 15)
                            .shadow(radius: 2)
                            .offset(y: 20)
                    }
                }
            }
            }
        
        .position(level.position)
    }
}



//
//  ProgresBarView.swift
//  MathQuest
//
//  Created by Vladuslav on 27.05.2025.
//

import SwiftUI

struct HpProgress: View {
    let currentHp: Int
    let totalHP: Int
    var body: some View {
        HStack{
            ProgressView(value: Double(currentHp),
                         total: Double(totalHP))
            .accentColor(.red)
            .scaleEffect(x: 1, y: 3)
            
            Text("\(currentHp)/\(totalHP)")
                .font(.custom("Press Start 2P", size: 15))
                .foregroundStyle(.red)
                .padding(5)
            
            Image("fullHeart")
                .resizable()
                .frame(width: 20, height: 20)
                .padding(5)
        }
        .padding(5)

    }
}

#Preview{
    HpProgress(currentHp: 5, totalHP: 5)
}

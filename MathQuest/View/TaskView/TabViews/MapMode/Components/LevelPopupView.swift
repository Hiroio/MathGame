//
//  LevelPopupView.swift
//  MathQuest
//
//  Created by Vladuslav on 08.05.2025.
//

import SwiftUI

struct LevelPopupView: View {
    let stars: Int
    let level: LevelData
    var onClose: () -> Void
    
    var body: some View {
        VStack(spacing: 16) {
            HStack(alignment: .center) {
                Text("Рівень \(level.number)")
                    .font(.title.bold())
                    .foregroundStyle(.white.mix(with: .gray, by: 0.3))
                Spacer()
                Button(action: onClose) {
                    Image(systemName: "xmark.circle.fill")
                        .font(.title2)
                        .foregroundColor(.gray)
                }
            }
            Text(level.description)
                .font(.title)
                .foregroundColor(.white.mix(with: .gray, by: 0.3))
            
            HStack(spacing: 4) {
                ForEach(0..<3) { i in
                    Image(systemName: i < stars ? "star.fill" : "star")
                        .font(.system(size: 32))
                        .foregroundColor(.yellow)
                }
            }
            
            
            
            NavigationLink(destination: LevelView(viewModel: LevelLogic(level: level))) {
                Text("Розпочати")
                    .padding()
                    .font(.custom("Press Start 2P", size: 24))
                    .frame(maxWidth: .infinity)
                    .background(.white.mix(with: .gray, by: 0.3))
                    .foregroundColor(.green.mix(with: .black, by: 0.4))
                    .cornerRadius(12)
            }
            .onTapGesture {
                onClose()
            }
        }
        .padding()
        .background(RoundedRectangle(cornerRadius: 20).fill(.green.mix(with: .black, by: 0.4)))
        .frame(maxWidth: .infinity)
        .frame(height: 300)
        .padding(.horizontal)
        .transition(.move(edge: .bottom).combined(with: .opacity))
    }
}
    
    


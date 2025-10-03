//
//  MapStats.swift
//  MathQuest
//
//  Created by Vladuslav on 03.06.2025.
//

import SwiftUI

struct AchievementCollected: View {
    var body: some View {
        VStack{
            Image(systemName: "sparkles")
                .font(.system(size: 55))
                .padding()
           Text("Досягнень зароблено")
                .font(.headline)
            Text("3")
                .font(.title)
                .padding(25)
                .overlay(
                    Circle()
                        .stroke(.black, lineWidth: 3)
                )
                .background(Circle().fill(AppColors.olive.opacity(0.5)))
                
        }
        .frame(maxWidth: 250, maxHeight: 200)
        .padding()
        .background(AppColors.peach.opacity(0.5))
        .background(AppColors.cocoa.opacity(0.7))
        .cornerRadius(30)
    }
}

#Preview {
    AchievementCollected()
}

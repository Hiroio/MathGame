//
//  CharacterUnit.swift
//  MathQuest
//
//  Created by Vladuslav on 02.09.2025.
//

import SwiftUI

struct CharacterUnit: View {
    @State private var index = 1
    let backgroundColor: Color
    let nameOfCharacter: String
    let totalFrames = 8
    let speed = 0.13
    var body: some View {
            Image("\(nameOfCharacter)\(index)")
            .resizable()
            .scaledToFit()
            .frame(height: 50)
            .padding()
            .shadow(radius: 0, x: 5, y: 5)
            .background(
                RoundedRectangle(cornerRadius: 30)
                    .foregroundStyle(backgroundColor.opacity(0.5))
                    .shadow(radius: 0, x: 5, y: 6)
            )
            .onAppear{
                Timer.scheduledTimer(withTimeInterval: speed, repeats: true){ _ in
                    index = index % totalFrames + 1
                }
            }
    }
    
}

#Preview {
    CharacterUnit(backgroundColor: .blue, nameOfCharacter: "WhiteCat_")
}

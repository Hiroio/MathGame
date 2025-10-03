//
//  Boxappearance.swift
//  MathQuest
//
//  Created by Vladuslav on 01.09.2025.
//

import SwiftUI

struct Boxappearance: View {
    let allCharacters: [GameCharacter]
    let nameOfPicture: String
    var body: some View {
        
            NavigationLink(destination: OpenBox(allCharacter: allCharacters)){
                ZStack{
                    RoundedRectangle(cornerRadius: 30)
                        .foregroundStyle(.yellow.mix(with: .white, by: 0.4).opacity(0.7))
                        .shadow(radius: 0, x: 6, y: 6)
                        .frame(height: 200)
                        
                        .overlay(
                            HStack(spacing: 0){
                                Text("1000")
                                    .font(.custom("Press Start 2P", size: 16))
                                    .foregroundStyle(.yellow)

                                Image("Coin")
                            }
                                .padding(5)
                                .background(
                                    Capsule()
                                        .foregroundStyle(.gray.opacity(0.8))
                                    
                                ),
                            alignment: .bottomTrailing
                            
                        )
                        .padding()
                    Image(nameOfPicture)
                        .scaledToFit()
                    
                }
                
            }
            .frame(height: 200)
    }
}

#Preview {
    Boxappearance(allCharacters: CharacterPools.petStore, nameOfPicture: "petStore")
}

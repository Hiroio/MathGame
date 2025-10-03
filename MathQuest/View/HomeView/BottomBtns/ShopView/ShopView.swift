//
//  ShopView.swift
//  MathQuest
//
//  Created by Vladuslav on 01.09.2025.
//

import SwiftUI

struct ShopView: View {
    var body: some View {
        ZStack{
            Color.orange.mix(with: .white, by: 0.5)
                .ignoresSafeArea()
            VStack{
                Boxappearance(allCharacters: CharacterPools.petStore, nameOfPicture: "petStore")
                HStack{
                    CharacterUnit(backgroundColor: .gray, nameOfCharacter: "WhiteCat_")
                    CharacterUnit(backgroundColor: .blue, nameOfCharacter: "ScienceDog_")
                    CharacterUnit(backgroundColor: .yellow, nameOfCharacter: "Thomas_")
                    CharacterUnit(backgroundColor: .yellow, nameOfCharacter: "Bear_")
                    
                    
                }
                .padding()
                Boxappearance(allCharacters: CharacterPools.schoolStore, nameOfPicture: "SchoolStore")
                HStack{
                    CharacterUnit(backgroundColor: .blue, nameOfCharacter: "SchoolarBoy_")
                    CharacterUnit(backgroundColor: .yellow, nameOfCharacter: "ScienceBlonde_")
                    CharacterUnit(backgroundColor: .yellow, nameOfCharacter: "ScienceMan_")
                    CharacterUnit(backgroundColor: .purple, nameOfCharacter: "Doctor_")
                    
                }
                .padding()
                
            }
            
        }
        .withBalance()
    }
}

#Preview {
    ShopView()
}

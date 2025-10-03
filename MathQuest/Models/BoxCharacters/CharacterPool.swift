//
//  CharacterPool.swift
//  MathQuest
//
//  Created by Vladuslav on 13.09.2025.
//

import SwiftUI

struct CharacterPools {
    static let petStore: [GameCharacter] = [
        GameCharacter(name: "White Cat", imageName: "WhiteCat_", backgroundColor: .white, rarity: .common, boxType: "PetStore"),
        GameCharacter(name: "Black Cat", imageName: "BlackCat_", backgroundColor: .black, rarity: .common, boxType: "PetStore"),
        GameCharacter(name: "Orange Cat", imageName: "OrangeCat_", backgroundColor: .orange, rarity: .common, boxType: "PetStore"),
        GameCharacter(name: "Floppy", imageName: "Floppy_", backgroundColor: .orange, rarity: .common, boxType: "PetStore"),
        GameCharacter(name: "Bear", imageName: "Bear_", backgroundColor: .brown, rarity: .common, boxType: "PetStore"),
        GameCharacter(name: "Ghost Cat", imageName: "GhostCat_", backgroundColor: .purple, rarity: .rare, boxType: "PetStore"),
        GameCharacter(name: "Weasel", imageName: "Weasel_", backgroundColor: .orange, rarity: .rare, boxType: "PetStore"),
        GameCharacter(name: "Science Dog", imageName: "ScienceDog_", backgroundColor: .blue, rarity: .rare, boxType: "PetStore"),
        GameCharacter(name: "Hat Cat", imageName: "HatCat_", backgroundColor: .yellow, rarity: .rare, boxType: "PetStore"),
        GameCharacter(name: "Chef Cat", imageName: "ChefCat_", backgroundColor: .orange, rarity: .epic, boxType: "PetStore"),
        GameCharacter(name: "Clothing Cat", imageName: "ClothingCat_", backgroundColor: .blue, rarity: .epic, boxType: "PetStore"),
        GameCharacter(name: "Clothing Cat 2", imageName: "ClothingCat2_", backgroundColor: .blue, rarity: .epic, boxType: "PetStore"),
        GameCharacter(name: "Thomas", imageName: "Thomas_", backgroundColor: .gray, rarity: .legendary, boxType: "PetStore"),
        
    ]
    
    static let schoolStore: [GameCharacter] = [
        GameCharacter(name: "Patrick", imageName: "RedSchoolar_", backgroundColor: .blue, rarity: .common, boxType: "SchoolStore"),
        GameCharacter(name: "Erica", imageName: "SchoolGirl_", backgroundColor: .blue, rarity: .common, boxType: "SchoolStore"),
        GameCharacter(name: "Eric", imageName: "SchoolarGlasses_", backgroundColor: .blue, rarity: .common, boxType: "SchoolStore"),
        GameCharacter(name: "Sheldon", imageName: "SchoolarBoy_", backgroundColor: .orange, rarity: .common, boxType: "SchoolStore"),
        GameCharacter(name: "Harvey", imageName: "Schoolar_", backgroundColor: .blue, rarity: .common, boxType: "SchoolStore"),
        GameCharacter(name: "Doctor", imageName: "Doctor_", backgroundColor: .green, rarity: .rare, boxType: "SchoolStore"),
        GameCharacter(name: "Iron", imageName: "ScienceMan_", backgroundColor: .purple, rarity: .rare, boxType: "SchoolStore"),
        GameCharacter(name: "Investor Two", imageName: "InvestorTwo_", backgroundColor: .purple, rarity: .rare, boxType: "SchoolStore"),
        GameCharacter(name: "Investor One", imageName: "BusinessMan_", backgroundColor: .purple, rarity: .rare, boxType: "SchoolStore"),
        GameCharacter(name: "Magenta", imageName: "ScientistPurple_", backgroundColor: .purple, rarity: .epic, boxType: "SchoolStore"),
        GameCharacter(name: "Science Mary", imageName: "ScienceBlonde_", backgroundColor: .yellow, rarity: .legendary, boxType: "SchoolStore"),
        GameCharacter(name: "Scientist Gabe", imageName: "ScientistGlasses_", backgroundColor: .blue, rarity: .legendary, boxType: "SchoolStore"),
        
        
        
    ]
}


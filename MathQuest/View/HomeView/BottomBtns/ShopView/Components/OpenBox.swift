//
//  OpenBox.swift
//  MathQuest
//
//  Created by Vladuslav on 03.09.2025.
//
import SwiftUI

struct OpenBox: View {
    @Environment(\.managedObjectContext) private var viewContext
    @FetchRequest(sortDescriptors: []) private var ownedCharacters: FetchedResults<OwnedCharacter>

    let allCharacter: [GameCharacter]
    
    @State private var state: OpenBoxState = .idle
    @State private var showBall = false
    @State private var ballOffsetY: CGFloat = -800
    @State private var ballRotation: Double = 0
    @State private var showFlash = false
    @State private var revealedCharacter: GameCharacter? = nil
    
    var body: some View {
        ZStack {
            Color.orange.mix(with: .white, by: 0.64)
                .ignoresSafeArea()
            
            VStack {
                switch state {
                case .idle:
                    VStack {
                        Image("petStore")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 200, height: 200)
                        
                        Button {
                            startOpening()
                        } label: {
                            Text("Start")
                                .font(.custom("Press Start 2P", size: 36))
                                .foregroundColor(.white)
                                .padding()
                                .background(
                                    RoundedRectangle(cornerRadius: 30)
                                        .fill(.yellow)
                                        .shadow(radius: 0, x: 6, y: 6)
                                )
                        }
                        
                        
                        LazyVGrid(columns: [GridItem(.adaptive(minimum: 70))]) {
                            ForEach(allCharacter, id: \.id) { char in
                                let alreadyOwned = ownedCharacters.contains { $0.imageName == char.imageName }
                                
                                CharacterUnit(backgroundColor: char.rarity.color ,nameOfCharacter: char.imageName)
                                    .opacity(alreadyOwned ? 0.4 : 1.0)
                            }
                        }
                        .padding()
                    }
                    
//                    Opening
                case .opening, .reveal:
                    if let revealed = revealedCharacter, state == .reveal {
                        Text(revealed.name)
                            .font(.custom("Press Start 2P", size: 30))
                            .foregroundColor(revealed.rarity.color)
                            .padding()
                        Text(revealed.rarity.rawValue)
                            .font(.custom("Press Start 2P", size: 16))
                            .foregroundColor(revealed.rarity.color)
                            .padding()
                        CharacterUnit(backgroundColor: revealed.rarity.color, nameOfCharacter: revealed.imageName)
                            .scaleEffect(2.0)
                            .frame(height: 150)
                            .padding()
                        
                        Button {
                            if let revealed = revealedCharacter {
                                saveCharacter(revealed)
                            }
                            state = .idle
                            revealedCharacter = nil
                        } label: {
                            Text("Accept")
                                .font(.custom("Press Start 2P", size: 24))
                                .foregroundColor(.white)
                                .padding()
                                .background(
                                    RoundedRectangle(cornerRadius: 30)
                                        .fill(revealed.rarity.color.mix(with: .gray, by: 0.4))
                                        .shadow(radius: 0, x: 6, y: 6)
                                )
                        }
                    }
                }
            }
            
            if showBall {
                Image("Gachapon")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 200, height: 200)
                    .offset(y: ballOffsetY)
                    .rotationEffect(.degrees(ballRotation))
                    .transition(.scale)
            }
            
            // Flash
            if showFlash {
                revealedCharacter?.rarity.color.mix(with: .white, by: 0.7)
                    .ignoresSafeArea()
            }
        }
    }
    
    private func startOpening() {
        state = .opening
        showBall = true
        ballOffsetY = -800
        
        // down
        withAnimation(.interpolatingSpring(stiffness: 120, damping: 10)) {
            ballOffsetY = 0
        }
        
        // bounce
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            withAnimation(.interpolatingSpring(stiffness: 150, damping: 5)) {
                ballOffsetY = -60
            }
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                withAnimation(.interpolatingSpring(stiffness: 150, damping: 10)) {
                    ballOffsetY = 0
                }
                
                // *Shake*
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                    withAnimation(.easeInOut(duration: 0.15).repeatCount(4, autoreverses: true)) {
                        ballRotation = 15
                    }
                }
            }
        }
        
        // Flash + characterr
        revealedCharacter = getRandomCharacter(from: allCharacter)!
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
            withAnimation(.easeIn(duration: 0.3)) {
                showFlash = true
            }
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
                withAnimation(.easeOut(duration: 0.8)) {
                    showFlash = false
                }
//                Випадіння персонажа


                withAnimation(.spring()) {
                    state = .reveal
                }
                showBall = false
                ballRotation = 0
            }
        }
    }
    private func getRandomCharacter(from pool: [GameCharacter]) -> GameCharacter? {
        let ownedNames = ownedCharacters.map { $0.imageName ?? "" }
        let available = pool.filter { !ownedNames.contains($0.imageName) }
        return available.randomElement()
    }
    func saveCharacter(_ char: GameCharacter) {
        let newChar = OwnedCharacter(context: viewContext)
        newChar.id = char.id
        newChar.name = char.name
        newChar.imageName = char.imageName
        newChar.rarity = char.rarity.rawValue
        newChar.boxType = char.boxType
        newChar.isSelected = false
        try? viewContext.save()
    }



}

enum OpenBoxState {
    case idle
    case opening
    case reveal
}

#Preview {
    OpenBox(allCharacter: CharacterPools.petStore)
}

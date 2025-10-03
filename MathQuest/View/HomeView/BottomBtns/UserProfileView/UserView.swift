//
//  UserProfile.swift
//  MathQuest
//
//  Created by Vladuslav on 01.09.2025.
//

import SwiftUI
import CoreData

struct UserView: View {
    @FetchRequest(
        entity: UserProfile.entity(),
        sortDescriptors: [],
        animation: .default
    ) private var profiles : FetchedResults<UserProfile>
    
    @FetchRequest(
        entity: OwnedCharacter.entity(),
        sortDescriptors: [NSSortDescriptor(keyPath: \OwnedCharacter.name, ascending: true)]
    ) var ownedCharacters: FetchedResults<OwnedCharacter>
    
    enum SheetPosition {
        case half     // 5/10
        case expanded // 8/10
    }
    
    @State private var isExpanded = false
    @State private var index: Int = 0
    @State private var timer: Timer? = nil
    @State private var sheetPosition: SheetPosition = .half
    @State private var dragOffset: CGFloat = 0
    @State private var username: String = "username"
    @State private var isEditing = false
    
    let options = ["First", "Map score:", "Tetris score:"]
//    
//    let characters = ["WhiteCat_","GhostCat_", "ScienceDog_", "SchoolarBoy_", "ScienceBlonde_", "ScienceMan_"]
    
    var body: some View {
        GeometryReader { geo in
            ZStack {
                Image("userBack1")
                    .resizable()
                    .ignoresSafeArea()

                // MARK: Персонажі зверху
                VStack{
                    VStack {
                        TabView {
                            ForEach(ownedCharacters, id: \.self) { char in
                                VStack(spacing: 12){
                                    Image("\(char.imageName ?? "Thomas_")\(index)")
                                        .resizable()
                                        .scaledToFit()
                                        .frame(height: 200)
                                        .scaleEffect(characterScale())
                                        .animation(.spring(), value: sheetPosition)
                                        .animation(.spring(), value: dragOffset)
                                        .shadow(radius: 30)
                                        .onAppear {
                                            startTimer()
                                        }
                                    Button{selectChar(character: char.imageName ?? "Thomas_")}label:{
                                        Text(char.imageName == profiles.first?.selectedCharacter ? "Selected" : "Select")
                                            .font(.custom("Press Start 2P", size: 24))
                                            .foregroundStyle(char.imageName == profiles.first?.selectedCharacter ? .yellow : .white)
                                            .padding()
                                            .background(
                                                RoundedRectangle(cornerRadius: 30)
                                                    .fill(char.imageName == profiles.first?.selectedCharacter ? .white.mix(with: .yellow, by: 0.2) : .yellow.mix(with: .gray, by: 0.2))
                                            )
                                    }.disabled(char.imageName == profiles.first?.selectedCharacter)
                                    
                                }
                            }
                        }
                        .tabViewStyle(PageTabViewStyle(indexDisplayMode: .automatic))
                    }
                    .frame(height: charactersHeight(for: geo.size.height))
                    .frame(maxHeight: .infinity, alignment: .top)
                    
                    
                    Image(isExpanded ? "arrowDown" : "arrowUp")
                        .resizable()
                        .frame(width: 80, height: 30)
                        .onTapGesture {
                            withAnimation{
                                isExpanded.toggle()
                            }
                        }
                        .zIndex(1)
                    ScrollView{
                    VStack(spacing: 12){
                        
                        Text(username)
                            .font(.custom("Press Start 2P", size: 24))
                            .foregroundColor(.black)
                            .underline(color: .black)
                            .padding(.top)
                            .onTapGesture {
                                if isExpanded{
                                    isEditing = true
                                }
                            }
                        Rectangle()
                            .frame(height: 3)
                            .foregroundStyle(.black.opacity(0.5))
                        Text("Stats:")
                            .font(.custom("Press Start 2P", size: 24))
                        //                         ---------MAP STATS------------
                        MapStats(mapCompleted: profiles.first?.mapCompleted ?? 0, mapCorrect: profiles.first?.mapCorrect ?? 0, mapIncorrect: profiles.first?.mapIncorrect ?? 0, mapStars: profiles.first?.MapStarsDict.values.reduce(0, +) ?? 0)
                            .onAppear{
                                print(profiles.first?.MapStarsDict ?? 0)
                            }
                        Rectangle()
                            .frame(height: 3)
                            .foregroundStyle(.black.opacity(0.5))
                        
                        //                        -------------TETRIS STATS------------
                        TetrisView(tetrisCompleted: profiles.first?.tetrisCompleted ?? 0, tetrisCorrect: profiles.first?.tetrisCorrect ?? 0, tetrisIncorrect: profiles.first?.tetrisIncorrect ?? 0, tetrisRecord: profiles.first?.tetrisRecord ?? 0)
                        Rectangle()
                            .frame(height: 3)
                            .foregroundStyle(.black.opacity(0.5))
                        
                        //                        -------------DUEL STATS---------------
                        DuelStats(duelCount: profiles.first?.duelCount ?? 0, duelLose: profiles.first?.duelLose ?? 0, duelWin: profiles.first?.duelWin ?? 0, duelBalance: profiles.first?.duelBalance ?? 0, duelAnswered: profiles.first?.duelAnswered ?? 0)
                        Spacer()
                    }
                    }
                    .ignoresSafeArea()
                    .frame(maxHeight: .infinity)
                    .frame(height: isExpanded ? geo.size.height : geo.size.height/1.5)
                    .frame(maxWidth: .infinity)
                    .background(
                        .gray.opacity(0.8)
                        
                    )
                    .cornerRadius(24)
                }
                if isEditing {
                    ZStack{
                        Color.white.opacity(0.4)
                            .ignoresSafeArea()
                        HStack(spacing: 0){
                            TextField("", text: $username, onCommit: {
                                isEditing = false
                            })
                            .multilineTextAlignment(.center)
                            .font(.custom("Press Start 2P", size: 24))
                            .textFieldStyle(PlainTextFieldStyle())
                        Image("Check")
                                .resizable()
                                .frame(width: 40, height: 40)
                                .onTapGesture {
                                    isEditing.toggle()
                                }
                        }
                    }
                }
                    
            }
        }
    }
    
    // MARK: Висота білого sheet
    private func sheetHeight(for screenHeight: CGFloat) -> CGFloat {
        if isExpanded {
            return screenHeight * 0.5
        }else{
            return screenHeight * 0.8
        }
    }
    
    // MARK: Висота блока персонажів
    private func charactersHeight(for screenHeight: CGFloat) -> CGFloat {
        if isExpanded {
            return screenHeight * 0.2
        }else{
            return screenHeight * 0.5
        }
    }
    
    // MARK: Масштабування персонажів
    private func characterScale() -> CGFloat {
        if isExpanded {
            return 0.7
        }else{
            return 1.5
        }
    }
    
    private func startTimer() {
        // щоб не запускати новий, якщо вже є
        guard timer == nil else { return }
        
        timer = Timer.scheduledTimer(withTimeInterval: 0.18, repeats: true) { _ in
            index = index % 8 + 1
        }
    }
    
    private func stopTimer() {
        timer?.invalidate()
        timer = nil
    }
    
    private func selectChar(character: String) {
        let context = CoreDataManager.shared.context
        if let profile = profiles.first {
            profile.selectedCharacter = character
            do {
                try context.save()
            } catch {
                print("❌ Помилка збереження при unlock: \(error)")
            }
        }
    }
}


#Preview {
    UserView()
}

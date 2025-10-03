//
//  MapModeView.swift
//  MathQuest
//
//  Created by Vladuslav on 06.05.2025.
//

import SwiftUI
import CoreData


struct MapModeView: View {
    @FetchRequest(
        sortDescriptors: [],          
        predicate: nil,
        animation: .default
    ) private var profiles: FetchedResults<UserProfile>
    
    @Environment(\.dismiss) var dismiss
    
    let levels: [LevelData] = StorageLevels.allLevels
    @State private var selectedLevel: LevelData? = nil
    @State private var showPopup = false
    
    var body: some View {
        ZStack {
            Image("backgroundMap")
                .resizable()
                
                .ignoresSafeArea()
            if let profile = profiles.first{
            VStack{
                
                ForEach(levels) { level in
                    
                        LevelButton(level: level, stars: profile.MapStarsDict[level.number] ?? 0) {
                            selectedLevel = level
                            withAnimation(.spring()) {
                                showPopup = true
                            }
                        }
                        
                    }
                }
                
                if let level = selectedLevel, showPopup {
                    Color.black.opacity(0.4) // фон під попапом
                        .ignoresSafeArea()
                        .onTapGesture {
                            withAnimation {
                                showPopup = false
                            }
                        }
                    
                    LevelPopupView(stars: profile.MapStarsDict[level.number] ?? 0, level: level,  onClose: {
                        withAnimation {
                            showPopup = false
                        }
                    })
                    .transition(.move(edge: .bottom).combined(with: .opacity))
                    .zIndex(1)
                }
            }
        }
        .navigationBarBackButtonHidden(true)
        .toolbar{
            ToolbarItem(placement: .topBarLeading){
                Text("<")
                    .font(.system(size: 32, weight: .bold))
                    .foregroundStyle(AppColors.plum)
                    .onTapGesture{dismiss()}
            }
        }
    }
}






#Preview {
    MapModeView()
}

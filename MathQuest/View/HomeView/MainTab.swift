//
//  MainTab.swift
//  MathQuest
//
//  Created by Vladuslav on 29.07.2025.
//

import SwiftUI

struct MainTab: View {
    @State private var isScaled = false
    var body: some View {
        NavigationStack {
            ZStack {
                Image("backgroundMain")
                    .resizable()
                    .scaledToFill()
                    .ignoresSafeArea()

                VStack(spacing: 0) {
                    ZStack {
                        Image("playBoard")
                            .resizable()
                            .scaledToFit()
                            .frame(maxHeight: 350)
                            .shadow(color: .black.opacity(0.4), radius: 0, x: 8, y: 11)

                        NavigationLink(destination: TasksView().withBalance(false)) {
                                Image("playButton")
                                .resizable()
                                .frame(width: 220, height: 200)
                                .drawingGroup()
                                .shadow(radius: 0, x:8, y:5)
                                .scaleEffect(isScaled ? 1.05 : 1.0)
//                                .animation(
//                                    Animation.easeInOut(duration: 1.0)
//                                        .repeatForever(autoreverses: false),
//                                    value: isScaled
//                                )
                                .onAppear{isScaled = true}

                        }
                    }
                    .padding(.top)
                    Spacer()

                    // Блок меню
                    HStack(spacing: 10) {
                        MenueButton(imgName: "userIcon", destination: UserView().withBalance(false))
                        MenueButton(imgName: "shopIcon", destination: ShopView().withBalance(false))
                        MenueButton(imgName: "Achievements", destination: AchievementsView())
                    }
                    Spacer()
                    
                }

                .padding(20)
            }
//            .overlay(alignment: .topTrailing){
//                BalanceView()
//                    .offset(x: -50, y: -25)
//            }
        }

    }
       
}

#Preview {
    MainTab()
}

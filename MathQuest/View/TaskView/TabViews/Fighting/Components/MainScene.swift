//
//  MainScene.swift
//  MathQuest
//
//  Created by Vladuslav on 21.09.2025.
//

import SwiftUI

struct MainScene: View {
    @Bindable var controller: BattleController
    @State private var index: Int = 1
    var body: some View {
        ZStack{
            Image("WaterType")
                .resizable()
                .ignoresSafeArea()
            VStack{
                HStack{
                    Text(controller.enemyCharacter)
                        .font(.custom("Press Start 2P", size: 24))
                    HpProgress(currentHp: controller.enemyHp, totalHP: controller.totalEnemyHp)
                }
                .padding(.horizontal,10)
                
//                Ворог
                SpriteView(baseName: "Fish1", animation: $controller.enemyAnimation)
                    .offset(x: 100, y: 150)
//                  Головний персонаж
                SpriteView(baseName: "Thomas", animation: $controller.playerAnimation)
                    .offset(x: -100, y: -80)
                
                HStack{
                    ForEach(1...3, id: \.self){i in
                        Image(controller.playerHp >= i ?  "fullHeart" : "emptyHeart")
                            .resizable()
                            .frame(width: 30, height: 30)
                    }
                    Spacer()
                }.padding(.horizontal)
            }
        }
    }
}

#Preview {
    FightingMenu()
}

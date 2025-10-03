//
//  FightingMenu.swift
//  MathQuest
//
//  Created by Vladuslav on 21.09.2025.
//

import SwiftUI

struct FightingMenu: View {
    @State private var index = 1
    @Environment(\.dismiss) var dismiss
    @State private var controller = BattleController()
    var body: some View {
        GeometryReader{ geo in
            ZStack{
                VStack(spacing: 0){
                    //                Animation and characters
                    MainScene(controller: controller)
                        .frame(height: geo.size.height * 0.7)
                    ZStack{
                        Color.yellow.mix(with: .black, by: 0.4).mix(with: .white, by: 0.6)
                            .ignoresSafeArea()
                        //                    Selection menu
                        StartSelectionMenu(controller: controller, geo: geo.size)
                            .ignoresSafeArea()
                            .frame(width: .infinity, height: geo.size.height * 0.3)
                    }
                    
                }
                if !controller.startbattle{
                    switch controller.screenState {
                        //                    Старт
                    case .start:
                        ZStack{
                            Color.black.opacity(0.9)
                                .ignoresSafeArea()
                            VStack{
                                Button{controller.startBattle()}label: {
                                    Text("Start")
                                        .font(.custom("Press Start 2P", size: 52))
                                        .foregroundColor(Color.white)
                                        .padding()
                                        .background(
                                            RoundedRectangle(cornerRadius: 30)
                                                .fill(.green.mix(with: .white, by: 0.2))
                                        )
                                        .shadow(radius: 0, x: 5, y: 1)
                                }
                                Button{dismiss()}label: {
                                    Text("Exit")
                                        .font(.custom("Press Start 2P", size: 18))
                                        .foregroundColor(Color.white)
                                        .padding()
                                        .background(
                                            RoundedRectangle(cornerRadius: 30)
                                                .fill(.red.mix(with: .white, by: 0.2))
                                        )
                                        .shadow(radius: 0, x: 5, y: 1)
                                }
                                .padding()
                            }
                        }
                        
                        //                    Якщо виграв
                    case .win:
                        ZStack{
                            Color.black.opacity(0.6)
                                .ignoresSafeArea()
                            VStack(spacing: 0){
                                Text("You")
                                    .font(.custom("Press Start 2P", size: 32))
                                    .foregroundStyle(.white)
                                Text("Win")
                                    .font(.custom("Press Start 2P", size: 82))
                                    .foregroundStyle(.blue.mix(with: .white, by: 0.2))
                                HStack{
                                    Text("\(controller.reward)")
                                        .foregroundStyle(.yellow)
                                        .font(.custom("Press Start 2P", size: 14))
                                    Image("Coin")
                                        .resizable()
                                        .frame(width: 30, height: 30)
                                }
                                Button{controller.startBattle()}label: {
                                    Text("Again")
                                        .font(.custom("Press Start 2P", size: 32))
                                        .foregroundColor(Color.white)
                                        .padding()
                                        .background(
                                            RoundedRectangle(cornerRadius: 30)
                                                .fill(.blue.mix(with: .white, by: 0.2))
                                        )
                                        .shadow(radius: 0, x: 5, y: 1)
                                }
                                .padding()
                                    Button{dismiss()}label: {
                                        Text("Exit")
                                            .font(.custom("Press Start 2P", size: 22))
                                            .foregroundColor(Color.white)
                                            .padding()
                                            .background(
                                                RoundedRectangle(cornerRadius: 30)
                                                    .fill(.red.mix(with: .white, by: 0.2))
                                            )
                                            .shadow(radius: 0, x: 5, y: 1)
                                    }
                                
                            }
                            
                        }
                        //                    Програв
                    case .lose:
                        ZStack{
                            Color.black.opacity(0.6)
                                .ignoresSafeArea()
                            VStack(spacing: 0){
                                Text("You")
                                    .font(.custom("Press Start 2P", size: 32))
                                    .foregroundStyle(.white)
                                Text("Lose")
                                    .font(.custom("Press Start 2P", size: 82))
                                    .foregroundStyle(.red)
                                HStack{
                                    Text("\(controller.reward)")
                                        .foregroundStyle(.red.mix(with: .black, by: 0.2))
                                        .font(.custom("Press Start 2P", size: 14))
                                    Image("Coin")
                                        .resizable()
                                        .frame(width: 30, height: 30)
                                }
                                Button{controller.startBattle()}label: {
                                    Text("Again")
                                        .font(.custom("Press Start 2P", size: 32))
                                        .foregroundColor(Color.white)
                                        .padding()
                                        .background(
                                            RoundedRectangle(cornerRadius: 30)
                                                .fill(.blue.mix(with: .white, by: 0.2))
                                        )
                                        .shadow(radius: 0, x: 5, y: 1)
                                }
                                .padding()
                                    Button{dismiss()}label: {
                                        Text("Exit")
                                            .font(.custom("Press Start 2P", size: 22))
                                            .foregroundColor(Color.white)
                                            .padding()
                                            .background(
                                                RoundedRectangle(cornerRadius: 30)
                                                    .fill(.red.mix(with: .white, by: 0.2))
                                            )
                                            .shadow(radius: 0, x: 5, y: 1)
                                    }
                                
                            }
                            
                        }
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
    
}

#Preview {
    FightingMenu()
}

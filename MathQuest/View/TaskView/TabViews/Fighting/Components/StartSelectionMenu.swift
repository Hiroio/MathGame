//
//  StartSelectionMenu.swift
//  MathQuest
//
//  Created by Vladuslav on 22.09.2025.
//

import SwiftUI


struct StartSelectionMenu: View {
    var controller: BattleController
    let geo: CGSize
    var body: some View {
        switch controller.selectionState {
            case .start:
                HStack(alignment: .center){
                    Button{controller.selectionState = .attack }label: {
                        Text("Start!")
                            .font(.custom("Press Start 2P", size: 24))
                            .foregroundStyle(.red.mix(with: .white, by: 0.1))
                            .frame(width: geo.width * 0.4)
                            .padding()
                            .background(
                                Circle()
                                    .stroke(.red.mix(with: .white, by: 0.1), lineWidth: 4)
                                    .frame(height: 170)
                            )
                    }
                    
                    .shadow(radius: 0, x: 4, y: 1)
                    
                    
                    Button{ controller.selectionState = .end}label: {
                        Text("Run!")
                            .font(.custom("Press Start 2P", size: 24))
                            .foregroundStyle(.white.mix(with: .black, by: 0.2))
                            .frame(width: geo.width * 0.4)
                            .padding()
                            .background(
                                Circle()
                                    .stroke(.white.mix(with: .black, by: 0.2), lineWidth: 4)
                                    .frame(height: 170)
                            )
                    }
                    .shadow(radius: 0, x: 4, y: 1)
                }
            case .attack:
                VStack{
                    HStack{
                        Button{controller.selectionState = .start}label: {
                            Text("<")
                                .font(.custom("Press Start 2P", size: 12))
                                .foregroundStyle(.black)
                        }
                        .padding()
                        Spacer()
                        Text("Choose your attack")
                            .font(.custom("Press Start 2P", size: 24))
                        Spacer()
                    }
                    Spacer()
                    HStack(spacing: 30){
                        ForEach(1...3, id: \.self){ i in
                            Text("-\(i)Hp")
                                .font(.custom("Press Start 2P", size: 22))
                                .foregroundStyle(.red)
                                
                                .background(
                                    Circle()
                                        .stroke(.red, lineWidth: 2)
                                        .frame(height: 100)
                                )
                                .shadow(radius: 0, x: 3, y: 1)
                                .onTapGesture {
                                    controller.ChoosingAttack(difficulty: i)
                                    controller.selectionState = .fight
                                }
                        }
                    }
                    Spacer()
                }
        case .fight:
            VStack(spacing: 15){
                Text("Choose the correct answer")
                    .font(.custom("Press Start 2P", size: 18))
                    .foregroundStyle(.gray)
                
                Text(controller.currentQuestion)
                    .font(.custom("Press Start 2P", size: 32))
                    .foregroundStyle(.red.mix(with: .black, by: 0.2))
                
                HStack{
                    ForEach([0, 1, controller.correctAnswer, 4].shuffled(), id: \.self){ option in
                        Text("\(option)")
                            .font(.custom("Press Start 2P", size: 24))
                            .foregroundStyle(.white)
                            .padding()
                            .background(
                                RoundedRectangle(cornerRadius: 30)
                                    .fill(.gray)
                            )
                            .onTapGesture {
                                controller.checkingAnswer(answer: option)
                            }
                    }
                }
            }
        case .check:
            VStack{
                Text(controller.checkFeed ? "Correct" : "Incorrect")
                    .font(Font.custom("Press Start 2P", size: 30))
                    .foregroundStyle(.white)
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 30)
                            .fill(controller.checkFeed ? .green : .red)
                    )
            }
            case .end:
                VStack{
                    Text("Are you sure?")
                        .font(.custom("Press Start 2P", size: 30))
                        .foregroundStyle(.gray)
                    Spacer()
                    HStack(spacing: 40){
                        Button{controller.startbattle = false}label: {
                            Text("Yes")
                                .foregroundStyle(.green)
                                .frame(width: geo.width * 0.3)
                                .background(
                                    Circle()
                                        .stroke(.green, lineWidth: 4)
                                        .frame(height: 200)
                                )
                        }
                        Button{controller.selectionState = .start}label: {
                            Text("No")
                                .foregroundStyle(.red)
                                .frame(width: geo.width * 0.3)
                                .background(
                                    Circle()
                                        .stroke(.red, lineWidth: 4)
                                        .frame(height: 200)
                                )
                        }
                        
                    }
                    .font(.custom("Press Start 2P", size: 25))
                    Spacer()
                }

        }

    }
}

#Preview {
 FightingMenu()
}

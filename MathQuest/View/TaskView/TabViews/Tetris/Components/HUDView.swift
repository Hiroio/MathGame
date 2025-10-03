//
//  HUDView.swift
//  MathQuest
//
//  Created by Vladuslav on 14.08.2025.
//

import SwiftUI

struct HUDView: View {
    @ObservedObject var controller: GameController
    
    let buttons: [[String]] = [
        ["1", "2", "3"],
        ["4", "5", "6"],
        ["7", "8", "9"],
        ["-", "0", "delete"]
    ]
    var body: some View {
        HStack{
            Spacer()
            Text(controller.playerAnswer)
                .font(.custom("Press Start 2P", size: 24))
                .foregroundColor(.white)
            Spacer()
            Button{controller.checkAnswer()}label:{
                Image(systemName: "capslock")
                    .foregroundStyle(.green)
                    .padding()
                    .background(
                        Circle()
                            .stroke(.green, lineWidth: 2)
                    )
            }
            .padding()
        }
        VStack{
            HStack{
                VStack{
                    ZStack{
                        Rectangle()
                            .fill(.red)
                            .fill(Color.black.opacity(0.2))
                            .frame(height: 5)
                        
                    }
                    
                    //                Допоміжна статистика
                    HStack(spacing: 12){
                        ForEach(1...3, id: \.self){ index in
                            Image(index <= controller.lives ? "fullHeart" : "emptyHeart")
                                .resizable()
                                .frame(width: 32, height: 32)
                                .scaleEffect(index == controller.lives ? 1.3 : 1.0)
                                .animation(.easeInOut(duration: 0.3), value: controller.lives)
                        }
                        Spacer()
                        Text("Score:\(controller.score)")
                            .font(.custom("Press Start 2P", size: 18))
                            .padding(.horizontal)
                            .foregroundStyle(.white)
                        
                        
                    }
                    .padding()
                    //                    Клавіатура
                    ForEach(buttons, id: \.self) { row in
                        HStack{
                            ForEach(row, id: \.self){ btn in
                                Button{
                                    buttonTapped(btn)
                                }label:{
                                    if btn == "delete"{
                                        Image("backSpace")
                                            .resizable()
                                            .scaledToFit()
                                            .frame(width: 90, height: 50)
                                    }else{
                                        Text(btn)
                                            .foregroundColor(.white)
                                            .frame(width: 90, height: 50)
                                            .font(.custom("Press Start 2P", size: 32))
                                    }
                                }
                                .background(
                                    RoundedRectangle(cornerRadius: 12)
                                        .fill(Color.indigo)
                                )
                                .drawingGroup()
                                .shadow(radius: 0, x:8, y:5)
                            }
                        }
                    }
                }
            }
        }
        .ignoresSafeArea()
        .background(
            Color.indigo.mix(with: .black, by: 0.3)
        )
    }
    
    private func buttonTapped(_ btn: String){
        switch btn {
        case "delete":
            if !controller.playerAnswer.isEmpty {
                controller.playerAnswer.removeLast()
            }
        case "✓":
            controller.checkAnswer()
            controller.playerAnswer.removeAll()
        default:
            controller.playerAnswer.append(btn)
        }
    }
}
    


struct HUD: PreviewProvider {
    static var previews: some View {
        HUDView(
            controller: GameController()

        )
    }
}

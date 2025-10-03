//
//  Tetris.swift
//  MathQuest
//
//  Created by Vladuslav on 13.08.2025.
//

import SwiftUI

struct Tetris: View {
    @ObservedObject var controller = GameController()
    @State private var wrongAnswer = true
    @State private var showMenu = false
    var body: some View {
        ZStack{
            Image("tetrisBack")
                .resizable()
                .ignoresSafeArea()
            
//            Приклади
            ForEach(controller.examples){ example in
                ExampleView(example: example)
            }
            
//            Відповіді
            VStack{
                Spacer()
                HUDView(controller: controller)
            }
            
            if controller.isGameOver {
                GameOverView(
                    score: controller.score,
                    onRestart: { controller.startGame() },
                    onMenu: { showMenu = true}
                )
                .onAppear{
                    controller.finishLevel()
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(Color.black.opacity(0.5))
            }
        }
        .overlay(
            Color.red
                .opacity(controller.screenFlash ? 0.3 : 0)
                .ignoresSafeArea()
        ).animation(.easeOut(duration: 0.3), value: controller.screenFlash)
        .onAppear{
            controller.startGame()
        }
        .onDisappear{
            controller.stopgame()
        }
        
    }
}


struct GameView_Previes: PreviewProvider {
    static var previews: some View {
        Tetris(
            controller: GameController(),

        )
    }
}

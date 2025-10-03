//
//  TetrisPreMenu.swift
//  MathQuest
//
//  Created by Vladuslav on 26.08.2025.
//

import SwiftUI


struct TetrisPreMenu: View {
    @State private var selectedTime: Int = 15
    @State private var isExpanded = false
    @State private var buttonFrame: CGRect = .zero
    
    let times = [15, 30, 60]
    
    var body: some View {
        ZStack{
            Image("selectionBack")
                .resizable()
                .ignoresSafeArea()
            VStack{
                Spacer()
                VStack(spacing: 10) {
                    Image("TetrisIcon")
                        .resizable()
                        .scaledToFit()
                        .frame(height: 200)
                    Text("Тетріс")
                        .font(.custom("Press Start 2P", size: 34))
                        .foregroundColor(.white)
                    
                    // Вибір теми
                    Text("Оберіть тему:")
                        .font(.custom("Press Start 2P", size: 22))
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                    
                    
                    // Вибір часу
                    Text("Час виконання")
                        .font(.custom("Press Start 2P", size: 22))
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                    
                    SegmentedPickerForBlitz(selected: $selectedTime)
                        .padding(.bottom, 30)
                    
                    
                    
                    // Кнопка Старт
                    NavigationLink(destination: Tetris()){
                        Text("Почати")
                            .font(.custom("Press Start 2P", size: 22))
                            .padding(25)
                            .background(.white)
                            .foregroundColor(.green.mix(with: .black, by: 0.4))
                            .cornerRadius(30)
                            .shadow(radius: 0, x: 5, y: 5)
                            .overlay(
                                RoundedRectangle(cornerRadius: 30)
                                    .stroke(.green.mix(with: .black, by: 0.4), lineWidth: 3)
                            )
                    }
                }
                
                
                Spacer()
            }
            .frame(width: 450)
        }
    }
}


#Preview {
    TetrisPreMenu()
}

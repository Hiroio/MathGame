//
//  AchievementsView.swift
//  MathQuest
//
//  Created by Vladuslav on 29.04.2025.
//

import SwiftUI

struct AchievementsView: View {
    @StateObject private var viewModel = AchievementsViewModel()

    var body: some View {
        ZStack{
            Image("AchievementBack")
                .resizable()
                .ignoresSafeArea()

            VStack{
                HStack {
                    Image(systemName: "star.fill")
                        .foregroundColor(.yellow)
                    Text("Монети: \(viewModel.balance)")
                        .font(.headline)
                        .foregroundColor(.white)
                    Spacer()
                }
                .padding(.horizontal)
                .padding(.top, 8)

                Text("Досягнення")
                    .font(.custom("Press Start 2P", size: 32))
                    .foregroundStyle(.white)
                    .shadow(radius: 0, x: 6, y: 5)
                    .padding()

                ScrollView {
                    VStack{
                    ForEach(viewModel.achievements) { achievement in
                        HStack {
                            RoundedRectangle(cornerRadius: 40)
                                .foregroundColor(.yellow)
                                .padding(.horizontal, 5)
                                .frame(width: 90, height: 80)
                            
                            VStack(alignment: .leading) {
                                Text(achievement.title)
                                    .font(.custom("Press Start 2P", size: 16))
                                Text(achievement.description)
                                    .font(.custom("Press Start 2P", size: 12))
                                    .padding(.top)
                                
                                if let date = viewModel.unlockedDate(id: achievement.id) {
                                    Text("Відкрито: \(date.formatted())")
                                        .font(.caption)
                                        .foregroundColor(.green)
                                }
                            }
                            
                            Spacer()
                            Image(systemName: viewModel.isUnlocked(id: achievement.id) ? "checkmark.circle" : "circle")
                                .font(.system(size: 30))
                                .padding()
                        }
                        .frame(maxWidth: .infinity, minHeight: 90)
                        .background(
                            .brown.mix(with: .white, by: 0.2)
                            .opacity(0.8)
                        )
                        .overlay(
                            viewModel.isUnlocked(id: achievement.id) ? .clear : .gray.opacity(0.5)
                        )
                        .cornerRadius(40)
                        .padding(5)
                    }
                }
                    .padding(.top)
                }
                .background(.brown.mix(with: .yellow, by: 0.3).opacity(0.7))
                .cornerRadius(40)
                .padding(.horizontal, 5)
            }
            .onAppear {
                // перевіряємо всі досягнення на виконання умов
                viewModel.checkAllAchievements()
            }

            // Простий toast коли щось відкрилось (опційно)
            if let last = viewModel.lastUnlocked {
                VStack {
                    Spacer()
                    HStack {
                        Spacer()
                        Text("+\(last.reward) монет — Досягнення!")
                            .padding()
                            .background(.ultraThinMaterial)
                            .cornerRadius(12)
                            .padding()
                    }
                }
                .transition(.move(edge: .bottom).combined(with: .opacity))
            }
        }
    }
}

#Preview {
    AchievementsView()
}

////
////  HomeView.swift
////  MathQuest
////
////  Created by Vladuslav on 29.04.2025.
////
//import SwiftUI
//
//struct HomeView: View {
//    var body: some View {
//        NavigationStack {
//            ZStack {
//                MathBackgroundView() // фон
//                VStack(spacing: 15) {
//                    
//                    Text("***Математична***")
//                        .font(.custom("Georgia", size: 36))
//                        .fontWeight(.bold)
//                        .foregroundColor(AppColors.plum)
//                    HStack{
//                        Text("***Пригода***")
//                            .font(.custom("Georgia", size: 34))
//                            .fontWeight(.bold)
//                            .foregroundStyle(AppColors.plum)
//                        Image(systemName: "function")
//                            .font(.system(size: 32, weight: .bold))
//                            .foregroundColor(AppColors.plum)
//                    }
//                    .padding(.bottom)
//                    VStack(spacing: 20){
//                        MenuButton(title: "Розпочати", icon: "play.fill", color: AppColors.cocoa, colortext: AppColors.peach.opacity(0.8), destination: TasksView())
//                        MenuButton(title: "Досягнення", icon: "star.fill", color: AppColors.cocoa.opacity(0.8),
//                                   colortext: AppColors.peach,  destination: AchievementsView())
//                        MenuButton(title: "Статистика", icon: "chart.bar.fill", color: AppColors.cocoa, colortext: AppColors.orange.opacity(0.8), destination: StatsView())
//                    }
//                    .padding(.vertical, 35)
//                    
//                }
//                .padding()
//                .background(AppColors.cocoa.opacity(0.3))
//                .cornerRadius(30)
//                .overlay(
//                    RoundedRectangle(cornerRadius: 30)
//                        .stroke(AppColors.plum, lineWidth: 3)
//                )
//                .padding(5)
//            }
//        }
//    }
//}
//
//
//
//#Preview {
//    HomeView()
//}

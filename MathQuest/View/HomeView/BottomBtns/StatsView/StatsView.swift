////
////  StatsView.swift
////  MathQuest
////
////  Created by Vladuslav on 03.05.2025.
////
//
//import SwiftUI
//
//struct StatsView: View {
//    @Environment(\.dismiss) var dismiss
//    @State var accountName: String = "Тестувальник"
//    var body: some View {
//        ZStack{
//            MathBackgroundView()
//            VStack(spacing: 0){
//                Text("Cтатистика")
//                    .font(.system(size: 32).bold())
//                    .foregroundColor(AppColors.plum)
//                ScrollView{
//                    HStack(alignment: .center){
//                        Image(systemName: "person.fill")
//                            .font(.title)
//                            .foregroundStyle(AppColors.olive)
//                        TextField("123", text: $accountName)
//                            .frame(maxWidth: 300)
//                            .textFieldStyle(.plain)
//                            .font(.title)
//                            .multilineTextAlignment(.center)
//                            .foregroundStyle(.black)
//                            .underline(color: .black)
//                    }
//                    .padding()
//                    BlitzStats()
//                    
//                    
//                    HStack(alignment: .center){
//                        TimeSpend()
//                        AchievementCollected()
//                    }
//                    .padding(.horizontal)
//                    
//                    MapStats()
//                }
//                .frame(maxWidth: .infinity, maxHeight: .infinity)
//                .background(AppColors.peach.opacity(0.9))
//                .cornerRadius(30)
//                .padding()
//            }
//        }
//        .navigationBarBackButtonHidden(true)
//        .toolbar{
//            ToolbarItem(placement: .topBarLeading){
//                Button("<"){
//                    dismiss()
//                }
//                .font(.title)
//                .foregroundColor(AppColors.cocoa)
//            }
//        }
//    }
//}
//
//
//#Preview {
//    StatsView()
//}

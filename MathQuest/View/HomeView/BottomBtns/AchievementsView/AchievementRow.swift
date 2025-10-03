////
////  SingleAchievementView.swift
////  MathQuest
////
////  Created by Vladuslav on 26.05.2025.
////
//
//import SwiftUI
//
//struct AchievementRow: View {
//    let achievement: Achievement
//
//    var body: some View {
//        HStack(alignment: .top, spacing: 16) {
//            Image(systemName: achievement.imageName)
//                .resizable()
//                .frame(width: 50, height: 50)
//                .padding(6)
//                .background(RoundedRectangle(cornerRadius: 12).strokeBorder(Color.brown, lineWidth: 2))
//
//            VStack(alignment: .leading, spacing: 6) {
//                Text(achievement.title)
//                    .font(.headline)
//                    .foregroundColor(.primary)
//
//                Text(achievement.description)
//                    .font(.subheadline)
//                    .foregroundColor(.secondary)
//
//                if let date = achievement.dateCompleted {
//                    Text("Досягнуто: \(formattedDate(date))")
//                        .font(.caption)
//                        .foregroundColor(.gray)
//                }
//            }
//
//            Spacer()
//
//            VStack {
//                Spacer()
//                if achievement.isCompleted {
//                    Image(systemName: "checkmark.circle.fill")
//                        .resizable()
//                        .foregroundColor(.green)
//                        .frame(width: 24, height: 24)
//                } else {
//                    Image(systemName: "circle")
//                        .resizable()
//                        .foregroundColor(.gray)
//                        .frame(width: 24, height: 24)
//                }
//            }
//        }
//        .padding(.vertical, 8)
//    }
//
//    private func formattedDate(_ date: Date) -> String {
//        let formatter = DateFormatter()
//        formatter.dateStyle = .medium
//        return formatter.string(from: date)
//    }
//}
//
//
//#Preview {
//    AchievementRow(achievement: sampleAchievements[0])
//}

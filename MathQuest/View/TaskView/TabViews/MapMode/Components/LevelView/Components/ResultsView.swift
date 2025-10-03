//
//  ResultView.swift
//  MathQuest
//
//  Created by Vladuslav on 27.05.2025.
//

import SwiftUI

struct ResultsView: View {
    @Environment(\.dismiss) var dismiss
    
    let results: [(question: String, isCorrect: Bool)]
    let stars: Int
    
    var body: some View {
        VStack(spacing: 20) {
            VStack{
                Text("Результати")
                    .font(.largeTitle.bold())
                    .padding(.top)
                
                HStack(spacing: 0) {
                    ForEach(0..<3, id: \.self) { i in
                        Image(systemName: i < stars ? "star.fill" : "star")
                            .foregroundColor(.yellow)
                            .font(.system(size: 66))
                            .overlay(
                                Image(systemName: "star")
                                    .foregroundStyle(AppColors.cocoa)
                                    .font(.system(size: 66))
                            )
                    }
                }
                .padding()
                
                ResultsList(results: results)
                
                Button{
                    dismiss()
                }label:{
                    Text("Закінчити")
                        .font(.title2.bold())
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(.red.opacity(0.2))
                        .foregroundColor(AppColors.plum)
                        .cornerRadius(30)
                        .overlay(
                            RoundedRectangle(cornerRadius: 30)
                                .stroke(AppColors.plum, lineWidth: 3)
                        )
                }
                .padding(.top, 35)
            }
            .padding()
            .background(AppColors.cocoa.opacity(0.2))
            .cornerRadius(30)
            .overlay(
                RoundedRectangle(cornerRadius: 30)
                    .stroke(AppColors.plum, lineWidth: 3)
                
            )
            
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding()
        .cornerRadius(30)
        .background(AppColors.peach.opacity(0.7))
    }
}


#Preview {
    let sampleResults = [
        (question: "2 + 2", isCorrect: true),
        (question: "5 - 3", isCorrect: false),
        (question: "7 × 8", isCorrect: true)
    ]
    
    ResultsView(results: sampleResults, stars: 2)
}

//
//  ResultsList.swift
//  MathQuest
//
//  Created by Vladuslav on 04.06.2025.
//

import SwiftUI

struct ResultsList: View {
    let results: [(question: String, isCorrect: Bool)]
    
    var body: some View {
        ScrollView{
            ForEach(Array(results.enumerated()), id: \.offset) { index, result in
                HStack{
                    Text("**\(index + 1).** *\(result.question)*")
                        .font(.title)
                    Spacer()
                    Image(systemName: result.isCorrect ? "checkmark.circle" : "xmark.circle")
                        .foregroundColor(result.isCorrect ? .green : .red)
                        .font(.title)
                }
                .padding()
                .background(index % 2 == 0 ? AppColors.olive.opacity(0.1) : Color.clear)
            }
        }
        .frame(maxHeight: 300)
        .background(AppColors.olive.opacity(0.2))
        .cornerRadius(30)
        .overlay(
            RoundedRectangle(cornerRadius: 30)
                .stroke(AppColors.plum, lineWidth: 3)
        )
    }
}

#Preview {
    let sampleResults = [
        (question: "2 + 2", isCorrect: true),
        (question: "5 - 3", isCorrect: false),
        (question: "7 × 8", isCorrect: true)
    ]
    ResultsList(results: sampleResults)
}

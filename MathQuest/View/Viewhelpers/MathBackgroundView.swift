//
//  MathBackgroundView.swift
//  MathQuest
//
//  Created by Vladuslav on 03.05.2025.
//

import SwiftUI

struct MathBackgroundView: View {
    let examples = [
        "5 × 6", "a² + b² = c²", "12 ÷ 3", "√16 = 4",
        "π ≈ 3.14", "3x + 2 = 11", "7² = 49", "8 + 9",
        "1 - 4", "2x + 2 = 4", "2² + 2 = 6", "21x + 2y + 3 = 0",
        "2131", "12² = 144", "51 - 21 = 30", "2 + 2 x 2 = 6"
    ]

    var body: some View {
        ZStack {
            Color(AppColors.olive.opacity(0.9))
                .ignoresSafeArea()
            ForEach(0..<examples.count, id: \.self) { index in
                Text(examples[index])
                    .font(.system(size: CGFloat.random(in: 18...30), weight: .light, design: .monospaced))
                    .foregroundColor(Color.white.opacity(0.9))
                    .position(
                        x: CGFloat.random(in: 20...UIScreen.main.bounds.width - 20),
                        y: CGFloat.random(in: 50...UIScreen.main.bounds.height - 50)
                    )
                    .rotationEffect(.degrees(Double.random(in: -20...20)))
            }
        }
        .ignoresSafeArea()
    }
}

#Preview {
    MathBackgroundView()
}

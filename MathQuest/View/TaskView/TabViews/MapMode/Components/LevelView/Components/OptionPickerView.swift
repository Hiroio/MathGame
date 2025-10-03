//
//  OptionPickerView.swift
//  MathQuest
//
//  Created by Vladuslav on 27.05.2025.
//

import SwiftUI

struct OptionPickerView: View {
    let colorTheme: Color
    let options: [String]
    @Binding var selected: String?
    
    var body: some View {
        HStack(spacing: 0) {
            ForEach(Array(options.enumerated()), id: \.element) { index, option in
                Button(action: {
                    selected = option
                }) {
                    Text(option)
                        .font(.custom("Press Start 2P", size: 18))
                        .foregroundStyle(selected == option ? .white : colorTheme.mix(with: .black, by: 0.3))
                        .frame(width: 80, height: 50)
                        .background(selected == option ? colorTheme.mix(with: .black, by: 0.3).opacity(0.5) : colorTheme.mix(with: .white, by: 0.2).opacity(0.1))
                }
                if index < 3 {
                    Rectangle()
                        .fill(colorTheme.mix(with: .black, by: 0.3))
                        .frame(width: 4, height: 50)
                }
            }
        }
        .background(colorTheme.mix(with: .white, by: 0.4).opacity(0.7))
        .cornerRadius(30)
        .overlay(
            RoundedRectangle(cornerRadius: 30)
                .stroke(colorTheme.mix(with: .black, by: 0.3), lineWidth: 4)
        )
    }
}


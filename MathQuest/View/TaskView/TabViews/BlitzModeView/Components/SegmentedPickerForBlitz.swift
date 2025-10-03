//
//  SegmentedPickerForBlitz.swift
//  MathQuest
//
//  Created by Vladuslav on 01.06.2025.
//

import SwiftUI

struct SegmentedPickerForBlitz: View {
    let times = [15, 30, 60]
    @Binding var selected: Int
    var body: some View {
        HStack(spacing: 0) {
            ForEach(0..<times.count, id: \.self) { index in
                let time = times[index]
                Button(action: {
                    selected = time
                }) {
                    HStack(spacing: 0) {
                        Text("\(time)")
                            .font(.custom("Press Start 2P", size: 16))
                            .drawingGroup()
                            .shadow(radius: 0, x: 2, y: 2)
                            .frame(width: 100, height: 60)
                            .background(
                                selected == time
                                ? .white.opacity(0.8)
                                : .white.opacity(0.6)
                            )
                            .foregroundColor(.green.mix(with: .black, by: 0.4))

                        // розділювач між кнопками
                        if index < times.count - 1 {
                            Rectangle()
                                .fill(.green.mix(with: .black, by: 0.2))
                                .frame(width: 5, height: 50)
                        }
                    }

                }
            }
            
        }
        .cornerRadius(30)
        .overlay(
            RoundedRectangle(cornerRadius: 30)
                .stroke(.green.mix(with: .black, by: 0.3), lineWidth: 4)
        )

    }
}

#Preview {
    BlitzModeView()
}

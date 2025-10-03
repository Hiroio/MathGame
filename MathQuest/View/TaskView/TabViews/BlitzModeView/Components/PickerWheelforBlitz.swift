//
//  PickerWheelforBlitz.swift
//  MathQuest
//
//  Created by Vladuslav on 01.06.2025.
//

import SwiftUI

// PreferenceKey для зчитування координат кнопки
struct ButtonFramePreferenceKey: PreferenceKey {
    static var defaultValue: CGRect = .zero
    static func reduce(value: inout CGRect, nextValue: () -> CGRect) {
        value = nextValue()
    }
}
struct PickerWheelforBlitz: View {
    let topics = ["Арифметика", "Дроби та відсотки", "Алгебраїчні вирази", "Геометрія", "Математична логіка", "Комбінаторика та ймовірність", "Числові послідовності", "Задачі на логіку", "Математика в житті", "Комбо"]

    @Binding var selected: String
    @Binding var isExpanded: Bool

    var body: some View {
        Button {
            withAnimation {
                isExpanded.toggle()
            }
        } label: {
            HStack {
                Text(selected)
                    .font(.custom("Press Start 2P", size: 18))
                    .foregroundColor(.green.mix(with: .black, by: 0.4))
                Spacer()
                Image(systemName: isExpanded ? "chevron.up" : "chevron.down")
                    .foregroundColor(.white)
            }
            .padding(.horizontal, 16)
            .frame(height: 50)
            .background(.white.opacity(0.5))
            .cornerRadius(12)
        }
        .background(
            GeometryReader { proxy in
                Color.clear
                    .preference(key: ButtonFramePreferenceKey.self, value: proxy.frame(in: .named("pickerArea")))
            }
        )
    }
}





#Preview {
    BlitzModeView()
}

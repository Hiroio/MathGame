//
//  BlitzModeView.swift
//  MathQuest
//
//  Created by Vladuslav on 06.05.2025.
//
import SwiftUI

struct BlitzModeView: View {
    let topics = ["Арифметика", "Дроби та відсотки", "Алгебраїчні вирази", "Геометрія", "Математична логіка", "Комбінаторика та ймовірність", "Числові послідовності", "Задачі на логіку", "Математика в житті", "Комбо"]
    @State private var selectedTopic = "Арифметика"
    @State private var selectedTime: Int = 15
    @State private var isExpanded = false
    @State private var buttonFrame: CGRect = .zero
    
    let times = [15, 30, 60]
    
    var body: some View {
        ZStack{
            Image("selectionBack")
                .resizable()
                .ignoresSafeArea()
            VStack{
                Spacer()
                VStack(spacing: 10) {
                    Image(systemName: "bolt.fill")
                        .foregroundStyle(.white)
                        .font(.custom("", size: 72).bold())
                    Text("Бліц")
                        .font(.custom("Press Start 2P", size: 34))
                        .foregroundColor(.white)
                    
                    // Вибір теми
                    Text("Оберіть тему:")
                        .font(.custom("Press Start 2P", size: 22))
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                    
                    
                    PickerWheelforBlitz(selected: $selectedTopic, isExpanded: $isExpanded)
                    
                    
                    // Вибір часу
                    Text("Час виконання")
                        .font(.custom("Press Start 2P", size: 22))
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                    
                    SegmentedPickerForBlitz(selected: $selectedTime)
                        .padding(.bottom, 40)
                    
                    
                    
                    // Кнопка Старт
                    Button(action: {
                        // Тут логіка запуску Бліцу
                    }) {
                        Text("Почати")
                            .font(.custom("Press Start 2P", size: 22))
                            .padding(25)
                            .background(.white)
                            .foregroundColor(.green.mix(with: .black, by: 0.4))
                            .cornerRadius(30)
                            .shadow(radius: 0, x: 5, y: 5)
                            .overlay(
                                RoundedRectangle(cornerRadius: 30)
                                    .stroke(.green.mix(with: .black, by: 0.4), lineWidth: 3)
                            )
                    }
                }
                .padding()
                .padding(25)
                
                Spacer()
            }
            .padding(40)
            .coordinateSpace(name: "pickerArea")
            if isExpanded {
                Color.black
                    .opacity(0.01)
                    .ignoresSafeArea()
                    .onTapGesture {
                        isExpanded = false
                    }
                ScrollView {
                    VStack(spacing: 0) {
                        ForEach(topics, id: \.self) { topic in
                            Button {
                                selectedTopic = topic
                                withAnimation {
                                    isExpanded = false
                                }
                            } label: {
                                Text(topic)
                                    .font(.custom("Press Start 2P", size: 14))
                                    .padding()
                                    .foregroundStyle(.green)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .background(.white.opacity(0.6))
                            }
                        }
                    }
                }
                .frame(maxWidth: 360, maxHeight: 300)
                .background(.white.opacity(0.5))
                .cornerRadius(12)
                .shadow(radius: 5)
                .position(x: 200, y: 565)
                .offset(y: isExpanded ? 0 : -300)
                .opacity(isExpanded ? 1 : 0)
                .animation(.easeInOut(duration: 0.3), value: isExpanded)
                .zIndex(2)

            }
        }
        .onPreferenceChange(ButtonFramePreferenceKey.self) { value in
            self.buttonFrame = value
        }
    }
}



#Preview {
    BlitzModeView()
}

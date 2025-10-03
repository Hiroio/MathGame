import SwiftUI
import AVFoundation
import SwiftUI

struct LevelView: View {
    @StateObject var viewModel: LevelLogic
    
    @Environment(\.dismiss) var dismiss
    
    @State private var feedbackColor: Color = .clear
    @State private var showFeedback = false
    @State private var showAlert = false
    @State private var selectedAnswer: String? = nil
    @State private var showResults = false
    
    var body: some View {
        
        let colorTheme = viewModel.level.colorTheme.mix(with: .black, by: 0.7)
        ZStack {
            Image("\(viewModel.level.background)")
                .resizable()
                .ignoresSafeArea()
            if showResults {
                ResultsView(results: viewModel.answerResults, stars: viewModel.starsEarned)
            } else{
                VStack {
                    Spacer()
                    Text(viewModel.level.title)
                        .font(.custom("Press Start 2P", size: 32))
                        .foregroundStyle(colorTheme.mix(with: .black, by: 0.7))
                        .padding()
                    VStack{
                        TaskScreen(colorTheme: colorTheme, currentTask: viewModel.currentQuestionIndex, currentQuestion: viewModel.currentQuestion)
                        
                        
                        //                MARK: PROGRES VIEW
                        
                        ProgresBarView(colorTheme: viewModel.level.colorTheme,currentQuestionIndex: viewModel.currentQuestionIndex)
                            .padding(.bottom)
                        
                        //                MARK: OPTIONS FOR ANSWERS
                        OptionPickerView(colorTheme: viewModel.level.colorTheme, options: viewModel.currentOptions, selected: $selectedAnswer)
                            .padding(.top, 25)
                        
                        
                        //                MARK: CONFIRMATION BUTTON
                        
                        ConfirmButton
                    }
                    .padding(.horizontal, 7)
                    .background(viewModel.level.colorTheme.mix(with: .black, by: 0.2).opacity(0.7))
                    .cornerRadius(30)
                    .overlay(
                        RoundedRectangle(cornerRadius:30)
                            .stroke(viewModel.level.colorTheme.mix(with: .black, by: 0.5), lineWidth: 3)
                    )
                    .padding(.horizontal, 7)
                    

                    Spacer()
                    Spacer()
                }
            }
        
                if showFeedback {
                    Rectangle()
                        .fill(feedbackColor)
                        .ignoresSafeArea()
                        .transition(.opacity)
                    
                }
            
            
        }
        .animation(.easeInOut, value: showFeedback)
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button(action: {
                    showAlert = true
                }) {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundColor(.red)
                        .padding(1)
                        .background(AppColors.peach)
                        .clipShape(Circle())
                }
                .alert(isPresented: $showAlert) {
                    Alert(
                        title: Text("Завершити рівень?"),
                        message: Text("Ваш прогрес буде втрачено."),
                        primaryButton: .destructive(Text("Так")) {
                            dismiss()
                        },
                        secondaryButton: .cancel(Text("Ні"))
                    )
                }
            }
        }
    }
    
    
    func handleAnswer(_ selected: String) {
        let isCorrect = viewModel.processAnswer(selected)
        
        feedbackColor = isCorrect ? .green.opacity(0.3) : .red.opacity(0.3)
        showFeedback = true
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            showFeedback = false
            
            if viewModel.isLevelFinished {
                viewModel.finishLevel()
                showResults = true

            }
        }
    }
    
    var ConfirmButton: some View {
        Button(action: {
            if let selecet = selectedAnswer{
                handleAnswer(selecet)
            }
            selectedAnswer = nil
        }) {
            Image(systemName: "checkmark.circle")
                .font(.system(size: 32, weight: .bold))
                .foregroundColor(viewModel.level.colorTheme.mix(with: .black, by: 0.4))
                .frame(width: 150, height: 50)
        }
        .background(selectedAnswer == nil ? Color.gray.opacity(0.5) : .green.opacity(0.4))
        .disabled(selectedAnswer == nil)
        .cornerRadius(30)
        .overlay(
            RoundedRectangle(cornerRadius: 30)
                .stroke(viewModel.level.colorTheme.mix(with: .black, by: 0.4), lineWidth: 3)
        )
        .padding()
    }
}



#Preview{
    LevelView(viewModel: LevelLogic(level: StorageLevels.fifthLevel))
}

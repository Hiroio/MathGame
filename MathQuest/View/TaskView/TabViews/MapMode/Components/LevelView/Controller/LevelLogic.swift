import Foundation
import SwiftUI
import CoreData

class LevelLogic: ObservableObject {
    @Published var level: LevelData
    @Published var questionSet: QuestionSet
    @Published var currentQuestionIndex: Int = 0
    @Published var currentDifficultyIndex: Int = 0
    @Published var selectedAnswer: String? = nil
    @Published var answerResults: [(question: String, isCorrect: Bool)] = []
    @Published var mistakes: Int = 0

    var starsEarned: Int {
        max(0, 3 - mistakes)
    }

    
    init(level: LevelData) {
        self.level = level
        self.questionSet = QuestionSet(questions: [], options: [], answers: []) // тимчасове значення

        if let loaded = loadQuestionSets(from: level.questionFile),
           loaded.indices.contains(currentDifficultyIndex) {
            self.questionSet = loaded[currentDifficultyIndex]
        }
    }

    
    var currentQuestion: String {
        questionSet.questions[currentQuestionIndex]
    }
    
    var currentOptions: [String] {
        questionSet.options[currentQuestionIndex]
    }
    
    var correctAnswer: String {
        questionSet.answers[currentQuestionIndex]
    }
    
    var isLevelFinished: Bool {
        return currentDifficultyIndex >= 3 || mistakes >= 3
    }


    
    func processAnswer(_ selected: String) -> Bool {
        let correct = selected == correctAnswer
        answerResults.append((question: currentQuestion, isCorrect: correct))
        
        if !correct {
            mistakes += 1
        }
        
        selectedAnswer = nil

        if mistakes >= 3 {
            print("⛔️ Досягнуто межу помилок — завершення рівня.")
            return correct
        }

        if currentQuestionIndex + 1 < 3 {
            currentQuestionIndex += 1
        } else if currentDifficultyIndex + 1 < 3 {
            currentDifficultyIndex += 1
            currentQuestionIndex = 0
            if let loaded = loadQuestionSets(from: level.questionFile),
               loaded.indices.contains(currentDifficultyIndex) {
                self.questionSet = loaded[currentDifficultyIndex]
            } else {
                self.questionSet = QuestionSet(questions: [], options: [], answers: [])
            }
        } else {
            currentDifficultyIndex += 1
            return correct
        }

        return correct
    }

    
    func loadQuestionSets(from file: String) -> [QuestionSet]? {
        guard let url = Bundle.main.url(forResource: file, withExtension: "json") else {
            print("❌ Не знайдено файл")
            return nil
        }
        do {
            let data = try Data(contentsOf: url)
            return try JSONDecoder().decode([QuestionSet].self, from: data)
        } catch {
            print("❌ Помилка декодування: \(error)")
            return nil
        }
    }

    func finishLevel() {
        // context
        let context = CoreDataManager.shared.context
        
        // UserProfile
        let request: NSFetchRequest<UserProfile> = UserProfile.fetchRequest()
        if let profile = try? context.fetch(request).first {
            
            // simpleData
            profile.mapCompleted += 1
            profile.mapCorrect += Int32(answerResults.filter { $0.isCorrect }.count)
            profile.mapIncorrect += Int32(answerResults.filter { !$0.isCorrect }.count)
            
            // checkedData
            var starsDict = profile.MapStarsDict
            if starsDict[level.number] ?? 0 < starsEarned{
                starsDict[level.number] = starsEarned
                switch starsEarned{
                case 1: profile.balance += 100;
                case 2: profile.balance += 300;
                case 3: profile.balance += 500;
                default: break;
                }
            }
            profile.MapStarsDict = starsDict
            print("Зберігаємо")
            do {
                try context.save()
            } catch {
                print("❌ Помилка збереження при unlock: \(error)")
            }
        }
    }

}

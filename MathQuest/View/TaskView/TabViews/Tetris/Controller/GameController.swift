//
//  GameController.swift
//  MathQuest
//
//  Created by Vladuslav on 13.08.2025.
//
import CoreData
import SwiftUI

class GameController: ObservableObject {
    @Published var examples: [TetrisItem] = []
    @Published var score: Int = 0
    @Published var lives: Int = 3
    @Published var playerAnswer: String = ""
    @Published var isGameOver: Bool = false
    @Published var screenFlash: Bool = false
    
    private var gameTimer: Timer?
    private var spawnTimer: Timer?
    
    private var screenHeight: CGFloat
    private var screenWeigth: CGFloat
    
    private var fallSpeed: CGFloat = 1.0
    private var spawnInterval: TimeInterval = 3.0
    private let palette: [Color] = [.mint, .blue, .yellow, .orange, .pink, .teal, .red]
    
    init(){
        self.screenHeight = UIScreen.main.bounds.height
        self.screenWeigth = UIScreen.main.bounds.width
    }
    
    func startGame() {
        score = 0
        lives = 3
        examples.removeAll()
        fallSpeed = 1.0
        spawnInterval = 3.0
        isGameOver = false
        
        gameTimer?.invalidate()
        spawnTimer?.invalidate()
        
        gameTimer = Timer.scheduledTimer(withTimeInterval: 0.016, repeats: true){ _ in
            self.updatePositions()
        }
        
        spawnTimer = Timer.scheduledTimer(withTimeInterval: spawnInterval, repeats: true){_ in
            self.spawnExample()
            self.fallSpeed *= 1.01
            self.spawnInterval *= 0.99
        }
    }
    
    func stopgame(){
        gameTimer?.invalidate()
        spawnTimer?.invalidate()
    }
    
    private func spawnExample(){
        let example = generateExample()
        examples.append(example)
    }
    
    private func generateExample() -> TetrisItem {
        let a = Int.random(in: 1...10)
        let b = Int.random(in: 1...10)
        let op = ["+", "-", "*"].randomElement()!
        let result: Int
        switch op {
        case "+":
            result = a + b
        case "-":
            result = a - b
        default:
            result = a * b
        }
        
        return TetrisItem(text: "\(a) \(op) \(b)", answer: result, positionY: 0, positionX: CGFloat.random(in: 70...(screenWeigth - 70)), color: palette.randomElement() ?? .orange)
    }
    
    private func updatePositions(){
        for i in examples.indices {
            examples[i].positionY += fallSpeed
        }
        checkBottomCollision()

    }
    
    private func checkBottomCollision(){
        examples.removeAll() { example in
            if example.positionY > screenHeight - 400{
                lives -= 1
                triggerFlash()
                playerAnswer = ""
                if lives <= 0 {
                    gameOver()
                }
                return true
            }
            return false
        }
    }
    func checkAnswer() {
        if let answer = Int(playerAnswer) {
            if let index = examples.firstIndex(where: {$0.answer == answer}) {
                examples.remove(at: index)
                score += 1
                playerAnswer = ""
            }else{
                triggerFlash()
            }
        }
        playerAnswer = ""
    }
    
    private func gameOver() {
        stopgame()
        isGameOver = true
    }
    
    private func triggerFlash() {
        screenFlash = true
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
            self.screenFlash = false
        }
    }
    func finishLevel() {
        // context
        let context = CoreDataManager.shared.context
        
        // UserProfile
        let request: NSFetchRequest<UserProfile> = UserProfile.fetchRequest()
        if let profile = try? context.fetch(request).first {
            
            // simpleData
            profile.tetrisCompleted += 1
            profile.tetrisCorrect += Int32(score)
            profile.tetrisIncorrect += Int32(3)
            
            // checkedData
            if profile.tetrisRecord < score{
                profile.tetrisRecord = Int32(score)
            }
            
//            balance
            profile.balance += Int32(score * 10)
            }
            do {
                try context.save()
            } catch {
                print("❌ Помилка збереження при unlock: \(error)")
            }
        }
    
    
    
}

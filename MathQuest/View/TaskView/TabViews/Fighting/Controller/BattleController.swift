//
//  FightingController.swift
//  MathQuest
//
//  Created by Vladuslav on 23.09.2025.
//

import SwiftUI
import CoreData

enum CharacterAnimation {
    case idle
    case punch
    case takeHit
    case dead
    
    var frameCount: Int {
        switch self {
        case .idle: return 4
        case .punch: return 6
        case .takeHit: return 6
        case .dead: return 7
        }
    }
    var duration: Double {
        switch self {
        case .idle: return .infinity
        case .punch: return 0.9
        case .takeHit: return 0.9
        case .dead: return 1.30
        }
    }
}

enum ScreenState {
    case start
    case win
    case lose
}

enum SelectionMenuState{
    case start
    case attack
    case fight
    case check
    case end
}

@Observable
class BattleController {
    var startbattle: Bool = false
    var checkFeed: Bool = false
    var selectionState: SelectionMenuState = .start
    var screenState: ScreenState = .start
    var reward: Int = 0
    var answered: Int = 0
    
    var enemyAnimation: CharacterAnimation = .idle
    var playerAnimation: CharacterAnimation = .idle
    var enemyHp: Int = 5
    var totalEnemyHp = 0
    var playerHp: Int = 3
    var enemyCharacter: String = "Fish1"
    var heroCharacter: String = "Thomas"
    
    var currentQuestion: String = ""
    var correctAnswer: Int = 0
    var currentAttack: Int = 0

    let enemyList: [String] = ["Alien", "Dragon", "EvilScientist", "Fish1", "Fish2", "Fish3", "Frog"]
    let firstDifficulty: [String: Int] = ["x + 15 = 27": 12, "3a - 7 = 8": 5]
    let secondDifficulty: [String: Int] = ["4x - 7 = 21": 7, "6a - 3a = 12": 2]
    let thirdDifficulty: [String: Int] = ["2(x - 3) = 4x - 10": 2, "3(x - 5) = 2(x - 4)": 7]
    
    func startBattle(){
        answered = 0
        enemyCharacter = enemyList.randomElement()!
        enemyHp = Int.random(in: 5...15)
        totalEnemyHp = enemyHp
        reward = enemyHp * 10
        selectionState = .start
        playerAnimation = .idle
        enemyAnimation = .idle
        withAnimation{
            startbattle = true
        }
    }
    
    func ChoosingAttack(difficulty: Int){
        currentAttack = difficulty
        switch difficulty {
        case 1:
            currentQuestion = firstDifficulty.keys.randomElement()!;
            correctAnswer = firstDifficulty[currentQuestion]!;
        case 2:
            currentQuestion =  secondDifficulty.keys.randomElement()!;
            correctAnswer = secondDifficulty[currentQuestion]!;
        case 3:
            currentQuestion = thirdDifficulty.keys.randomElement()!;
            correctAnswer = thirdDifficulty[currentQuestion]!;
        default: break
        }
        
    }
    
    func checkingAnswer(answer: Int){
        answered += 1
        addingBalance()
//        Правильна Відповідь
        if answer == correctAnswer {
            withAnimation{
                checkFeed = true
                selectionState = .check
            }
            print("атака")
            playerAnimation = .punch
            
//            Провірка чи ворог не помер
            if enemyHp <= currentAttack{
                withAnimation{
                    print("смерть")
                    enemyHp = 0
                }
                savingData(end: true)
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.85) {
                    self.enemyAnimation = .dead
                }
                DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) {
                    self.screenState = .win
                    self.startbattle = false
                    self.selectionState = .start
                }
                
                
            }else{
                withAnimation{
                    enemyHp -= currentAttack
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.85) {
                        self.enemyAnimation = .takeHit
                    }
                }
            }
//            Не правильна відповідь
        }else{
            withAnimation{
                checkFeed = false
                selectionState = .check
            }
            enemyAnimation = .punch

            
            withAnimation{
                playerHp -= 1
            }
//            якщо персонаж помер
            if playerHp == 0 {
                withAnimation{
                    savingData(end: false)
                    DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) {
                        self.screenState = .lose
                        self.startbattle = false
                        self.selectionState = .start
                    }
                    
                }
            }else{
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.75) {
                    self.playerAnimation = .takeHit
                }
            }
        }
        withAnimation{
            DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                self.selectionState = .attack
            }
        }
        print(playerAnimation)
        print(enemyAnimation)
    }
    
    // + balance for difficult
    
    func addingBalance() {
        switch currentAttack{
        case 1:
            reward += 10
        case 2:
            reward += 25
        case 3:
            reward += 50
        default: break
        }
    }
//    saving coredata
    func savingData(end: Bool) {
        let context = CoreDataManager.shared.context
        
        let request: NSFetchRequest<UserProfile> = UserProfile.fetchRequest()
        if let profile = try? context.fetch(request).first {
                    
            if end{
                profile.duelWin += 1
                profile.duelBalance += Int32(reward)
                profile.balance += Int32(reward)
            }else{profile.duelLose += 1}
            profile.duelCount += 1
            profile.duelAnswered += Int32(answered)
        }
        do {
            try context.save()
        } catch {
            print("❌ Помилка збереження при unlock: \(error)")
        }
    }
}

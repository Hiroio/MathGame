//
//  UserProfile.swift
//  MathQuest
//
//  Created by Vladuslav on 11.05.2025.
//

import Foundation
import CoreData

@objc(UserProfile)
public class UserProfile: NSManagedObject {}

extension UserProfile {
    @nonobjc public class func fetchRequest() -> NSFetchRequest<UserProfile> {
        return NSFetchRequest<UserProfile>(entityName: "UserProfile")
    }
    
    var achievementsDict: [Int: Date] {
        get {
            guard let data = achievements else { return [:] }
            return (try? JSONDecoder().decode([Int: Date].self, from: data)) ?? [:]
        }
        set {
            achievements = try? JSONEncoder().encode(newValue)
        }
    }
    
    var MapStarsDict: [Int: Int]{
        get{
            guard let data = mapStars else {return [:]}
            return (try? JSONDecoder().decode([Int: Int].self, from: data)) ?? [:]
        }
        set {
            mapStars = try? JSONEncoder().encode(newValue)
        }
    }
    @NSManaged public var achievements: Data?
    
    @NSManaged public var balance: Int32
    @NSManaged public var username: String
    @NSManaged public var tetrisCompleted: Int32
    @NSManaged public var tetrisCorrect: Int32
    @NSManaged public var tetrisIncorrect: Int32
    @NSManaged public var tetrisRecord: Int32
    @NSManaged public var mapCompleted: Int32
    @NSManaged public var mapStars: Data?
    @NSManaged public var mapCorrect: Int32
    @NSManaged public var mapIncorrect: Int32
    @NSManaged public var timeSpent: Double
    @NSManaged public var duelCount: Int32
    @NSManaged public var duelLose: Int32
    @NSManaged public var duelWin: Int32
    @NSManaged public var duelBalance: Int32
    @NSManaged public var duelAnswered: Int32
    @NSManaged public var selectedCharacter: String
}

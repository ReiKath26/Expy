//
//  Reflection.swift
//  Expy
//
//  Created by Kathleen Febiola Susanto on 30/12/26.
//

import Foundation
import SwiftData

@Model
final class Reflection {
    var beforeAnxiety: Int
    var date: Date
    var startHour: Int
    var startMinute: Int
    var endHour: Int
    var endMinute: Int
    var activity: String
    var samePlace: Bool
    var afterAnxiety: Int
    var symptoms: Set<String>
    var challenges: Set<String>
    var achievement: Set<String>
    var note: String?
    
    init(beforeAnxiety: Int, date: Date, startHour: Int, startMinute: Int, endHour: Int, endMinute: Int, activity: String, samePlace: Bool, afterAnxiety: Int, symptoms: Set<String>, challenges: Set<String>, achievement: Set<String>, note: String) {
        self.beforeAnxiety = beforeAnxiety
        self.date = date
        self.startHour = startHour
        self.startMinute = startMinute
        self.endHour = endHour
        self.endMinute = endMinute
        self.activity = activity
        self.samePlace = samePlace
        self.afterAnxiety = afterAnxiety
        self.symptoms = symptoms
        self.challenges = challenges
        self.achievement = achievement
        self.note = note
    }
}

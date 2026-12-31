//
//  Goal Setup.swift
//  Expy
//
//  Created by Kathleen Febiola Susanto on 31/12/26.
//
import Foundation
import SwiftData

@Model
final class GoalSetup {
    var goal: Goal
    var seededActivities: Set<String>
    
    init(goal: Goal, seededActivities: Set<String>) {
        self.goal = goal
        self.seededActivities = seededActivities
    }
}

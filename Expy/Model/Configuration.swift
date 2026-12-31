//
//  Configuration.swift
//  Expy
//
//  Created by Kathleen Febiola Susanto on 30/12/26.
//

import Foundation
import SwiftData


enum Goal: CaseIterable
{
    case alone
    case crowded
    case transportation
}

enum Grounding: CaseIterable
{
    case breathing
    case observation
}


@Model
final class Configuration {
    var name: String
    var goal: Goal
    var target: Int
    var exposures: Set<String>
    var grounding: Grounding
    var notification: Bool
    
    init(name: String, goal: Goal, target: Int, exposures: Set<String>, grounding: Grounding, notification: Bool) {
        self.name = name
        self.goal = goal
        self.target = target
        self.exposures = exposures
        self.grounding = grounding
        self.notification = notification
    }
}

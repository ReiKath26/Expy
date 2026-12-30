//
//  Item.swift
//  Expy
//
//  Created by Kathleen Febiola Susanto on 30/12/26.
//

import Foundation
import SwiftData

@Model
final class Item {
    var timestamp: Date
    
    init(timestamp: Date) {
        self.timestamp = timestamp
    }
}

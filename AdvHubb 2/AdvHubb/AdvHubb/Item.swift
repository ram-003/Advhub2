//
//  Item.swift
//  AdvHubb
//
//  Created by SAIL on 22/09/25.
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

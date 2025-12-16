//
//  Item.swift
//  pep's letter pals
//
//  Created by Monika Suresh Ilamkar on 15/12/25.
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

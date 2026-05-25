//
//  Task.swift
//  TaskTracker
//
//  Created by Harshith on 24/05/26.
//

import Foundation
import SwiftData

@Model
class Task: Identifiable {
    var id = UUID()
    var title: String
    var isCompleted: Bool = false
    
    init(title: String, isCompleted: Bool = false){
        self.title = title
        self.isCompleted = isCompleted
    }
}

//
//  TaskTrackerApp.swift
//  TaskTracker
//
//  Created by Harshith on 24/05/26.
//

import SwiftUI
import SwiftData

@main
struct TaskTrackerApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: Task.self)
    }
}

//
//  ClassSchedulerApp.swift
//  ClassScheduler
//
//  Created by Clay Walkup on 2/16/26.
//

import SwiftUI
import SwiftData

@main
struct ScheduleApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: ClassBlock.self)
    }
}

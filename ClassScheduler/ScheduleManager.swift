//
//  Untitled.swift
//  ClassScheduler
//
//  Created by Clay Walkup on 2/16/26.
//

import Foundation
import SwiftUI
import Combine
import Swift
import SwiftData

class ScheduleManager: ObservableObject {
    
    @Query(sort: \ClassBlock.startHour) private var schedule: [ClassBlock]

    
    func currentClass(for date: Date = Date()) -> ClassBlock? {
        let calendar = Calendar.current
        let weekday = calendar.component(.weekday, from: date)
        
        let daySchedule = schedule.filter { $0.weekday == weekday}
        if daySchedule.count == 0 {
            return nil
        }
        
        return daySchedule.first(where:{ $0.isHappening(at: date)})
    }
    
    func nextClass(for date: Date = Date()) -> ClassBlock? {
        let calendar = Calendar.current
        let weekday = calendar.component(.weekday, from: date)
        
        let daySchedule = schedule.filter { $0.weekday == weekday}
        if daySchedule.count == 0 {
            return nil
        }
        let nowMinutes = calendar.component(.hour, from: date) * 60 +
                         calendar.component(.minute, from: date)
        
        return daySchedule
            .filter { $0.startTotalMinutes() > nowMinutes }
            .sorted { $0.startTotalMinutes() < $1.startTotalMinutes() }
            .first
    }
    
    func minutesRemaining(for date: Date = Date()) -> Int? {
        guard let current = currentClass(for: date) else { return nil }
        
        let calendar = Calendar.current
        let nowMinutes = calendar.component(.hour, from: date) * 60 +
                         calendar.component(.minute, from: date)
        
        return current.endTotalMinutes() - nowMinutes
    }
}

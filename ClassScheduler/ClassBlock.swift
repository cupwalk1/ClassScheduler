//
//  ClassBlock.swift
//  ClassScheduler
//
//  Created by Clay Walkup on 2/16/26.
//
import SwiftUI
import SwiftData

@Model
class ClassBlock {
    var name: String
    var startHour: Int
    var startMinute: Int
    var endHour: Int
    var endMinute: Int
    var weekday: Int   // 1 = Sunday ... 7 = Saturday
    
    init(
        name: String,
        startHour: Int,
        startMinute: Int,
        endHour: Int,
        endMinute: Int,
        weekday: Int
    ) {
        self.name = name
        self.startHour = startHour
        self.startMinute = startMinute
        self.endHour = endHour
        self.endMinute = endMinute
        self.weekday = weekday
    }
    
    func startTotalMinutes() -> Int {
            return startHour * 60 + startMinute
        }
    func endTotalMinutes() -> Int {
            return endHour * 60 + endMinute
        }

    func isHappening(at date: Date) -> Bool {
        let calendar = Calendar.current
        let nowMinutes =
            calendar.component(.hour, from: date) * 60 +
            calendar.component(.minute, from: date)

        return nowMinutes >= startTotalMinutes()
            && nowMinutes <= endHour * 60 + endMinute
    }
}

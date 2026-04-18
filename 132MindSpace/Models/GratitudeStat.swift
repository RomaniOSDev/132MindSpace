//
//  GratitudeStat.swift
//  132MindSpace
//

import Foundation

struct GratitudeStat {
    var totalEntries: Int
    var streakDays: Int
    var topCategories: [(GratitudeCategory, Int)]
    var topMoods: [(GratitudeMood, Int)]
    var monthlyActivity: [(String, Int)]
    var averageEntriesPerWeek: Double
}

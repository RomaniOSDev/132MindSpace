//
//  GratitudeChallenge.swift
//  132MindSpace
//

import Foundation

struct GratitudeChallenge: Identifiable, Codable {
    let id: UUID
    var name: String
    var description: String
    var days: Int
    var currentDay: Int
    var startDate: Date
    var isActive: Bool
    var entries: [UUID]
}

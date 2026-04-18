//
//  GratitudeEntry.swift
//  132MindSpace
//

import Foundation

struct GratitudeEntry: Identifiable, Codable, Equatable {
    let id: UUID
    let date: Date
    var title: String
    var description: String
    var category: GratitudeCategory
    var mood: GratitudeMood
    var tags: [String]
    var people: [String]?
    var location: String?
    var imageName: String?
    var isFavorite: Bool
    let createdAt: Date

    var formattedDate: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMMM d, yyyy"
        formatter.locale = Locale(identifier: "en_US")
        return formatter.string(from: date)
    }

    var formattedTime: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "HH:mm"
        formatter.locale = Locale(identifier: "en_US")
        return formatter.string(from: date)
    }

    var preview: String {
        if description.count > 100 {
            return String(description.prefix(100)) + "..."
        }
        return description
    }
}

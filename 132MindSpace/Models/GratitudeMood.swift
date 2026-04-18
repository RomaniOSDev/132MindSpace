//
//  GratitudeMood.swift
//  132MindSpace
//

import Foundation

enum GratitudeMood: String, CaseIterable, Codable {
    case grateful = "Grateful"
    case happy = "Happy"
    case peaceful = "Peaceful"
    case inspired = "Inspired"
    case joyful = "Joyful"
    case hopeful = "Hopeful"
    case loved = "Loved"

    var icon: String {
        switch self {
        case .grateful: return "hands.sparkles.fill"
        case .happy: return "face.smiling.fill"
        case .peaceful: return "leaf.fill"
        case .inspired: return "lightbulb.fill"
        case .joyful: return "sun.max.fill"
        case .hopeful: return "star.fill"
        case .loved: return "heart.fill"
        }
    }
}

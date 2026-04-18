//
//  GratitudeCategory.swift
//  132MindSpace
//

import Foundation

enum GratitudeCategory: String, CaseIterable, Codable {
    case people = "People"
    case health = "Health"
    case work = "Work & Study"
    case nature = "Nature"
    case family = "Family"
    case friendship = "Friendship"
    case achievement = "Achievements"
    case simpleJoy = "Simple joys"
    case self_ = "About myself"
    case other = "Other"

    var icon: String {
        switch self {
        case .people: return "person.2.fill"
        case .health: return "heart.fill"
        case .work: return "briefcase.fill"
        case .nature: return "leaf.fill"
        case .family: return "house.fill"
        case .friendship: return "hand.raised.fill"
        case .achievement: return "star.fill"
        case .simpleJoy: return "sun.max.fill"
        case .self_: return "person.fill"
        case .other: return "circle.fill"
        }
    }

    var emoji: String {
        switch self {
        case .people: return "👥"
        case .health: return "❤️"
        case .work: return "💼"
        case .nature: return "🌿"
        case .family: return "🏠"
        case .friendship: return "🤝"
        case .achievement: return "🏆"
        case .simpleJoy: return "☀️"
        case .self_: return "🧘"
        case .other: return "✨"
        }
    }
}

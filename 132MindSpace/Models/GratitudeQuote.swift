//
//  GratitudeQuote.swift
//  132MindSpace
//

import Foundation

struct GratitudeQuote: Identifiable, Codable {
    let id: UUID
    var text: String
    var author: String
    var isFavorite: Bool
}

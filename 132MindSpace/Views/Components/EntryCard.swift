//
//  EntryCard.swift
//  132MindSpace
//

import SwiftUI

struct EntryCard: View {
    let entry: GratitudeEntry

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text(entry.category.emoji)
                    .font(.title2)
                    .shadow(color: Color.black.opacity(0.06), radius: 2, x: 0, y: 1)

                VStack(alignment: .leading) {
                    Text(entry.title)
                        .font(.headline)
                        .foregroundColor(.mindAccent)

                    Text(entry.formattedDate)
                        .font(.caption)
                        .foregroundColor(.mindMuted)
                }

                Spacer()

                if entry.isFavorite {
                    Image(systemName: "star.fill")
                        .foregroundStyle(
                            LinearGradient(
                                colors: [Color.mindAccent, Color.mindAccent.opacity(0.65)],
                                startPoint: .top,
                                endPoint: .bottom
                            )
                        )
                        .font(.caption)
                        .shadow(color: Color.mindAccent.opacity(0.35), radius: 4, x: 0, y: 2)
                }

                Image(systemName: entry.mood.icon)
                    .foregroundStyle(
                        LinearGradient(
                            colors: [Color.mindAccent, Color.mindAccent.opacity(0.7)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .font(.caption)
            }

            Text(entry.preview)
                .font(.body)
                .foregroundColor(.mindAccent)
                .lineLimit(3)

            if let people = entry.people, !people.isEmpty {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack {
                        ForEach(people, id: \.self) { person in
                            HStack {
                                Image(systemName: "person.circle.fill")
                                    .font(.caption)
                                Text(person)
                                    .font(.caption)
                            }
                            .padding(.horizontal, 8)
                            .padding(.vertical, 4)
                            .background(
                                LinearGradient(
                                    colors: [Color.mindAccent.opacity(0.14), Color.mindAccent.opacity(0.06)],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .foregroundColor(.mindAccent)
                            .cornerRadius(12)
                            .shadow(color: Color.mindAccent.opacity(0.12), radius: 4, x: 0, y: 2)
                        }
                    }
                }
            }

            if !entry.tags.isEmpty {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack {
                        ForEach(entry.tags, id: \.self) { tag in
                            Text("#\(tag)")
                                .font(.caption2)
                                .foregroundColor(.mindMuted)
                        }
                    }
                }
            }
        }
        .padding()
        .mindElevatedCard(cornerRadius: 18, style: .surface)
    }
}

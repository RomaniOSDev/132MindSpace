//
//  MiniEntryCard.swift
//  132MindSpace
//

import SwiftUI

struct MiniEntryCard: View {
    let entry: GratitudeEntry

    var body: some View {
        HStack {
            Text(entry.category.emoji)
                .font(.title2)

            VStack(alignment: .leading) {
                Text(entry.title)
                    .font(.headline)
                    .foregroundColor(.mindAccent)

                Text(entry.formattedTime)
                    .font(.caption)
                    .foregroundColor(.mindMuted)
            }

            Spacer()

            Image(systemName: entry.mood.icon)
                .foregroundStyle(
                    LinearGradient(
                        colors: [Color.mindAccent, Color.mindAccent.opacity(0.65)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .font(.caption)
        }
        .padding()
        .mindSoftLift(cornerRadius: 12)
        .padding(.horizontal)
    }
}

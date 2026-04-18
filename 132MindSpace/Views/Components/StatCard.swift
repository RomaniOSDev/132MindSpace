//
//  StatCard.swift
//  132MindSpace
//

import SwiftUI

struct StatCard: View {
    let title: String
    let value: String
    let icon: String
    let color: Color

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Image(systemName: icon)
                    .foregroundStyle(
                        LinearGradient(
                            colors: [color, color.opacity(0.75)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                Text(title)
                    .foregroundColor(.mindMuted)
                    .font(.caption)
            }

            Text(value)
                .foregroundColor(.mindAccent)
                .font(.title2)
                .bold()
                .lineLimit(2)
                .minimumScaleFactor(0.7)
        }
        .padding()
        .frame(minWidth: 140, maxWidth: .infinity, alignment: .leading)
        .mindElevatedCard(cornerRadius: 14, style: .accentTint)
    }
}

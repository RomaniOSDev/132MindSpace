//
//  ChallengeCard.swift
//  132MindSpace
//

import SwiftUI

struct ChallengeCard: View {
    let challenge: GratitudeChallenge

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(challenge.name)
                    .font(.headline)
                    .foregroundColor(.mindAccent)

                Spacer()

                if challenge.isActive {
                    Text("Active")
                        .font(.caption)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 2)
                        .background(
                            LinearGradient(
                                colors: [Color.mindAccent.opacity(0.18), Color.mindAccent.opacity(0.08)],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .foregroundColor(.mindAccent)
                        .cornerRadius(8)
                        .shadow(color: Color.mindAccent.opacity(0.15), radius: 4, x: 0, y: 2)
                }
            }

            Text(challenge.description)
                .font(.caption)
                .foregroundColor(.mindMuted)

            HStack {
                Text("Day \(challenge.currentDay)/\(max(challenge.days, 1))")
                    .font(.caption)
                    .foregroundColor(.mindAccent)

                Spacer()

                ProgressView(value: Double(challenge.currentDay) / Double(max(challenge.days, 1)))
                    .tint(.mindAccent)
                    .frame(width: 100, height: 4)
                    .shadow(color: Color.mindAccent.opacity(0.25), radius: 3, x: 0, y: 1)
            }
        }
        .padding()
        .mindElevatedCard(cornerRadius: 16, style: .accentTint)
    }
}

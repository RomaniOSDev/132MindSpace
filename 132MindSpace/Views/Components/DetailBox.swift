//
//  DetailBox.swift
//  132MindSpace
//

import SwiftUI

struct DetailBox: View {
    let title: String
    let value: String
    let icon: String
    let color: Color

    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .foregroundStyle(
                    LinearGradient(
                        colors: [color, color.opacity(0.75)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .font(.title2)
                .shadow(color: color.opacity(0.25), radius: 4, x: 0, y: 2)

            Text(value)
                .font(.caption)
                .foregroundColor(.mindMuted)
                .multilineTextAlignment(.center)

            Text(title)
                .font(.caption2)
                .foregroundColor(.mindMuted)
        }
        .padding()
        .frame(maxWidth: .infinity)
        .mindSoftLift(cornerRadius: 14)
    }
}

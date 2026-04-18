//
//  CalendarDayCell.swift
//  132MindSpace
//

import SwiftUI

struct CalendarDayCell: View {
    let date: Date
    let hasEntry: Bool
    let entryCount: Int

    private var calendar: Calendar { Calendar.current }

    var body: some View {
        VStack(spacing: 3) {
            Text("\(calendar.component(.day, from: date))")
                .font(.caption.weight(hasEntry ? .semibold : .regular))
                .foregroundColor(hasEntry ? .mindAccent : .mindMuted)

            if hasEntry {
                Circle()
                    .fill(
                        LinearGradient(
                            colors: [Color.mindAccent, Color.mindAccent.opacity(0.65)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 5, height: 5)
                    .shadow(color: Color.mindAccent.opacity(0.45), radius: 3, x: 0, y: 1)
            }

            if entryCount > 1 {
                Text("\(entryCount)")
                    .font(.caption2)
                    .foregroundColor(.mindMuted)
            }
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 6)
        .padding(.horizontal, 2)
        .background {
            if hasEntry {
                RoundedRectangle(cornerRadius: 10, style: .continuous)
                    .fill(
                        LinearGradient(
                            colors: [Color.mindAccent.opacity(0.16), Color.mindAccent.opacity(0.05)],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
                    .shadow(color: Color.mindAccent.opacity(0.12), radius: 4, x: 0, y: 2)
            }
        }
    }
}

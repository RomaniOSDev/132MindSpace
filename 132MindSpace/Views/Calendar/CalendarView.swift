//
//  CalendarView.swift
//  132MindSpace
//

import SwiftUI

struct CalendarView: View {
    @ObservedObject var viewModel: MindSpaceViewModel
    @State private var visibleMonth: Date = Date()
    @State private var selectedDate: Date?
    @State private var selectedEntry: GratitudeEntry?

    private let calendar = Calendar.current
    private let weekdayHeaders = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"]

    private var monthYearString: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMMM yyyy"
        formatter.locale = Locale(identifier: "en_US")
        return formatter.string(from: visibleMonth)
    }

    private var daysInMonth: [Date?] {
        guard let monthStart = calendar.date(from: calendar.dateComponents([.year, .month], from: visibleMonth)),
              let _ = calendar.range(of: .day, in: .month, for: visibleMonth) else { return [] }

        let firstWeekday = calendar.component(.weekday, from: monthStart)
        let leadingEmpty = (firstWeekday + 5) % 7

        var result: [Date?] = Array(repeating: nil, count: leadingEmpty)
        let range = calendar.range(of: .day, in: .month, for: visibleMonth)!

        for day in range {
            if let d = calendar.date(byAdding: .day, value: day - 1, to: monthStart) {
                result.append(d)
            }
        }
        while result.count % 7 != 0 {
            result.append(nil)
        }
        return result
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    VStack(spacing: 14) {
                        HStack {
                            Button(action: previousMonth) {
                                Image(systemName: "chevron.left")
                                    .font(.body.weight(.semibold))
                                    .foregroundColor(.white)
                                    .frame(width: 40, height: 40)
                                    .background(
                                        LinearGradient(
                                            colors: [Color.mindAccent, Color.mindAccent.opacity(0.75)],
                                            startPoint: .topLeading,
                                            endPoint: .bottomTrailing
                                        )
                                    )
                                    .clipShape(Circle())
                                    .shadow(color: Color.mindAccent.opacity(0.35), radius: 8, x: 0, y: 4)
                            }

                            Spacer()

                            Text(monthYearString)
                                .font(.title2.weight(.semibold))
                                .foregroundColor(.mindAccent)

                            Spacer()

                            Button(action: nextMonth) {
                                Image(systemName: "chevron.right")
                                    .font(.body.weight(.semibold))
                                    .foregroundColor(.white)
                                    .frame(width: 40, height: 40)
                                    .background(
                                        LinearGradient(
                                            colors: [Color.mindAccent, Color.mindAccent.opacity(0.75)],
                                            startPoint: .topLeading,
                                            endPoint: .bottomTrailing
                                        )
                                    )
                                    .clipShape(Circle())
                                    .shadow(color: Color.mindAccent.opacity(0.35), radius: 8, x: 0, y: 4)
                            }
                        }
                        .padding(.horizontal, 4)

                        HStack {
                            ForEach(weekdayHeaders, id: \.self) { day in
                                Text(day)
                                    .frame(maxWidth: .infinity)
                                    .foregroundColor(.mindMuted)
                                    .font(.caption.weight(.medium))
                            }
                        }

                        LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 7)) {
                            ForEach(Array(daysInMonth.enumerated()), id: \.offset) { _, date in
                                if let date {
                                    CalendarDayCell(
                                        date: date,
                                        hasEntry: viewModel.hasEntry(on: date),
                                        entryCount: viewModel.entryCount(on: date)
                                    )
                                    .onTapGesture {
                                        selectedDate = date
                                    }
                                } else {
                                    Color.clear
                                        .aspectRatio(1, contentMode: .fit)
                                }
                            }
                        }
                    }
                    .padding(18)
                    .mindElevatedCard(cornerRadius: 20, style: .accentTint)
                    .padding(.horizontal)

                    if let selectedDate {
                        VStack(alignment: .leading, spacing: 10) {
                            Text(formattedDate(selectedDate))
                                .font(.headline)
                                .foregroundColor(.mindAccent)
                                .padding(.horizontal, 4)

                            ForEach(viewModel.entriesOnDate(selectedDate)) { entry in
                                MiniEntryCard(entry: entry)
                                    .onTapGesture {
                                        selectedEntry = entry
                                    }
                            }
                        }
                        .padding(.top, 4)
                    }
                }
                .padding(.vertical)
            }
            .mindScreenBackground()
            .navigationTitle("Gratitude calendar")
            .navigationBarTitleDisplayMode(.large)
            .sheet(item: $selectedEntry) { entry in
                EntryDetailView(viewModel: viewModel, entryId: entry.id)
            }
        }
    }

    private func previousMonth() {
        if let d = calendar.date(byAdding: .month, value: -1, to: visibleMonth) {
            visibleMonth = d
        }
    }

    private func nextMonth() {
        if let d = calendar.date(byAdding: .month, value: 1, to: visibleMonth) {
            visibleMonth = d
        }
    }
}

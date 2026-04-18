//
//  MindSpaceViewModel.swift
//  132MindSpace
//

import Combine
import Foundation

@MainActor
final class MindSpaceViewModel: ObservableObject {
    @Published var entries: [GratitudeEntry] = []
    @Published var quotes: [GratitudeQuote] = []
    @Published var challenges: [GratitudeChallenge] = []

    var totalEntries: Int {
        entries.count
    }

    var streakDays: Int {
        let calendar = Calendar.current
        var streak = 0
        var date = calendar.startOfDay(for: Date())

        while true {
            let hasEntry = entries.contains { calendar.isDate($0.date, inSameDayAs: date) }
            if hasEntry {
                streak += 1
                guard let previous = calendar.date(byAdding: .day, value: -1, to: date) else { break }
                date = previous
            } else {
                break
            }
        }

        return streak
    }

    var monthlyEntries: Int {
        let calendar = Calendar.current
        let currentMonth = calendar.component(.month, from: Date())
        let currentYear = calendar.component(.year, from: Date())
        return entries.filter {
            calendar.component(.month, from: $0.date) == currentMonth
                && calendar.component(.year, from: $0.date) == currentYear
        }.count
    }

    var topCategory: GratitudeCategory? {
        let grouped = Dictionary(grouping: entries, by: { $0.category })
        return grouped.max { $0.value.count < $1.value.count }?.key
    }

    var averageWords: Int {
        guard !entries.isEmpty else { return 0 }
        let totalWords = entries.reduce(0) { $0 + $1.description.split(separator: " ").count }
        return totalWords / entries.count
    }

    var averageEntriesPerWeek: Double {
        guard !entries.isEmpty else { return 0 }
        let calendar = Calendar.current
        guard let oldest = entries.min(by: { $0.date < $1.date })?.date else { return 0 }
        let startOldest = calendar.startOfDay(for: oldest)
        let startToday = calendar.startOfDay(for: Date())
        let days = max(1, calendar.dateComponents([.day], from: startOldest, to: startToday).day ?? 1)
        let weeks = Double(days) / 7.0
        return Double(entries.count) / max(weeks, 1.0 / 7.0)
    }

    var todayQuote: GratitudeQuote? {
        let calendar = Calendar.current
        let dayOfYear = calendar.ordinality(of: .day, in: .year, for: Date()) ?? 1
        guard !quotes.isEmpty else { return nil }
        return quotes[dayOfYear % quotes.count]
    }

    var topCategories: [(GratitudeCategory, Int)] {
        let grouped = Dictionary(grouping: entries, by: { $0.category })
        return grouped.map { ($0.key, $0.value.count) }
            .sorted { $0.1 > $1.1 }
            .prefix(5)
            .map { $0 }
    }

    var topMoods: [(GratitudeMood, Int)] {
        let grouped = Dictionary(grouping: entries, by: { $0.mood })
        return grouped.map { ($0.key, $0.value.count) }
            .sorted { $0.1 > $1.1 }
            .prefix(5)
            .map { $0 }
    }

    struct WeeklyActivity: Identifiable {
        let day: String
        let count: Int

        var id: String { day }
    }

    var weeklyActivity: [WeeklyActivity] {
        let calendar = Calendar.current
        let today = Date()
        let weekDays = (0..<7).compactMap { calendar.date(byAdding: .day, value: -$0, to: today) }.reversed()

        return weekDays.map { date in
            let count = entries.filter { calendar.isDate($0.date, inSameDayAs: date) }.count
            let formatter = DateFormatter()
            formatter.dateFormat = "E"
            formatter.locale = Locale(identifier: "en_US")
            return WeeklyActivity(day: formatter.string(from: date), count: count)
        }
    }

    func hasEntry(on date: Date) -> Bool {
        let calendar = Calendar.current
        return entries.contains { calendar.isDate($0.date, inSameDayAs: date) }
    }

    func entryCount(on date: Date) -> Int {
        let calendar = Calendar.current
        return entries.filter { calendar.isDate($0.date, inSameDayAs: date) }.count
    }

    func entriesOnDate(_ date: Date) -> [GratitudeEntry] {
        let calendar = Calendar.current
        return entries.filter { calendar.isDate($0.date, inSameDayAs: date) }
            .sorted { $0.createdAt > $1.createdAt }
    }

    func addEntry(_ entry: GratitudeEntry) {
        entries.append(entry)
        updateChallenges()
        saveToUserDefaults()
    }

    func updateEntry(_ entry: GratitudeEntry) {
        if let index = entries.firstIndex(where: { $0.id == entry.id }) {
            entries[index] = entry
            updateChallenges()
            saveToUserDefaults()
        }
    }

    func deleteEntry(_ entry: GratitudeEntry) {
        entries.removeAll { $0.id == entry.id }
        saveToUserDefaults()
    }

    func toggleFavorite(_ entry: GratitudeEntry) {
        if let index = entries.firstIndex(where: { $0.id == entry.id }) {
            entries[index].isFavorite.toggle()
            saveToUserDefaults()
        }
    }

    func addQuote(_ quote: GratitudeQuote) {
        quotes.append(quote)
        saveToUserDefaults()
    }

    func deleteQuote(_ quote: GratitudeQuote) {
        quotes.removeAll { $0.id == quote.id }
        saveToUserDefaults()
    }

    func addChallenge(_ challenge: GratitudeChallenge) {
        challenges.append(challenge)
        saveToUserDefaults()
    }

    func deleteChallenge(_ challenge: GratitudeChallenge) {
        challenges.removeAll { $0.id == challenge.id }
        saveToUserDefaults()
    }

    func startChallenge(_ challenge: GratitudeChallenge) {
        if let index = challenges.firstIndex(where: { $0.id == challenge.id }) {
            challenges[index].isActive = true
            challenges[index].startDate = Date()
            challenges[index].currentDay = 1
            saveToUserDefaults()
        }
    }

    private func updateChallenges() {
        for i in challenges.indices where challenges[i].isActive {
            let startDate = challenges[i].startDate
            let daysSinceStart = Calendar.current.dateComponents([.day], from: Calendar.current.startOfDay(for: startDate), to: Calendar.current.startOfDay(for: Date())).day ?? 0
            challenges[i].currentDay = min(daysSinceStart + 1, max(challenges[i].days, 1))

            if challenges[i].currentDay >= challenges[i].days {
                challenges[i].isActive = false
            }
        }
        saveToUserDefaults()
    }

    private let entriesKey = "mindspace_entries"
    private let quotesKey = "mindspace_quotes"
    private let challengesKey = "mindspace_challenges"

    func saveToUserDefaults() {
        if let encoded = try? JSONEncoder().encode(entries) {
            UserDefaults.standard.set(encoded, forKey: entriesKey)
        }
        if let encoded = try? JSONEncoder().encode(quotes) {
            UserDefaults.standard.set(encoded, forKey: quotesKey)
        }
        if let encoded = try? JSONEncoder().encode(challenges) {
            UserDefaults.standard.set(encoded, forKey: challengesKey)
        }
    }

    func loadFromUserDefaults() {
        if let data = UserDefaults.standard.data(forKey: entriesKey),
           let decoded = try? JSONDecoder().decode([GratitudeEntry].self, from: data) {
            entries = decoded
        }

        if let data = UserDefaults.standard.data(forKey: quotesKey),
           let decoded = try? JSONDecoder().decode([GratitudeQuote].self, from: data) {
            quotes = decoded
        }

        if let data = UserDefaults.standard.data(forKey: challengesKey),
           let decoded = try? JSONDecoder().decode([GratitudeChallenge].self, from: data) {
            challenges = decoded
        }

        if entries.isEmpty {
            loadDemoData()
        }
    }

    private func loadDemoData() {
        let entry1 = GratitudeEntry(
            id: UUID(),
            date: Date().addingTimeInterval(-86400),
            title: "A beautiful sunset",
            description: "Today I saw an incredible sunset. The sky was orange and pink, and I felt calm and grateful.",
            category: .nature,
            mood: .peaceful,
            tags: ["sunset", "nature"],
            people: nil,
            location: "Park",
            imageName: nil,
            isFavorite: true,
            createdAt: Date()
        )

        let entry2 = GratitudeEntry(
            id: UUID(),
            date: Date().addingTimeInterval(-172800),
            title: "Help from a friend",
            description: "My friend helped me with a project when I felt stuck. Thank you for the support!",
            category: .friendship,
            mood: .grateful,
            tags: ["friendship", "support"],
            people: ["Alex"],
            location: nil,
            imageName: nil,
            isFavorite: false,
            createdAt: Date()
        )

        entries = [entry1, entry2]

        let quote = GratitudeQuote(
            id: UUID(),
            text: "Gratitude turns what we have into enough.",
            author: "Melody Beattie",
            isFavorite: true
        )

        quotes = [quote]

        let challenge = GratitudeChallenge(
            id: UUID(),
            name: "30 days of gratitude",
            description: "Write three things you are grateful for every day",
            days: 30,
            currentDay: 2,
            startDate: Date().addingTimeInterval(-172800),
            isActive: true,
            entries: []
        )

        challenges = [challenge]
        saveToUserDefaults()
    }
}

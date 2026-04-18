//
//  HomeView.swift
//  132MindSpace
//

import SwiftUI

struct HomeView: View {
    @ObservedObject var viewModel: MindSpaceViewModel
    @Binding var selectedTab: Int

    @State private var showAddEntry = false
    @State private var selectedEntry: GratitudeEntry?

    private var greeting: String {
        let hour = Calendar.current.component(.hour, from: Date())
        switch hour {
        case 5..<12: return "Good morning"
        case 12..<17: return "Good afternoon"
        case 17..<22: return "Good evening"
        default: return "Hello"
        }
    }

    private var todayHeadline: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "EEEE, MMMM d"
        formatter.locale = Locale(identifier: "en_US")
        return formatter.string(from: Date())
    }

    private var recentEntries: [GratitudeEntry] {
        Array(viewModel.entries.sorted { $0.date > $1.date }.prefix(3))
    }

    private var entriesToday: Int {
        let cal = Calendar.current
        let today = cal.startOfDay(for: Date())
        return viewModel.entries.filter { cal.isDate($0.date, inSameDayAs: today) }.count
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    heroHeader

                    quickStatsRow

                    primaryAddButton

                    shortcutsSection

                    if let quote = viewModel.todayQuote {
                        quoteCard(quote)
                    }

                    recentSection
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 28)
            }
            .mindScreenBackground()
            .navigationBarTitleDisplayMode(.large)
            .navigationTitle("Today")
            .sheet(isPresented: $showAddEntry) {
                AddEntryView(viewModel: viewModel, editingEntry: nil)
            }
            .sheet(item: $selectedEntry) { item in
                EntryDetailView(viewModel: viewModel, entryId: item.id)
            }
        }
    }

    private var heroHeader: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 6) {
                    Text(greeting)
                        .font(.title2)
                        .fontWeight(.semibold)
                        .foregroundColor(.mindAccent)

                    Text(todayHeadline)
                        .font(.subheadline)
                        .foregroundColor(.mindMuted)
                }

                Spacer()

                ZStack {
                    Circle()
                        .fill(
                            LinearGradient(
                                colors: [Color.mindAccent.opacity(0.35), Color.mindAccent.opacity(0.12)],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .frame(width: 58, height: 58)
                        .shadow(color: Color.mindAccent.opacity(0.35), radius: 14, x: 0, y: 8)

                    Image(systemName: "sun.max.fill")
                        .font(.title2)
                        .foregroundStyle(
                            LinearGradient(
                                colors: [Color.mindAccent, Color.mindAccent.opacity(0.7)],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                }
            }

            Text("Take a breath and note what made today a little brighter.")
                .font(.subheadline)
                .foregroundColor(.mindMuted)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(.top, 8)
    }

    private var quickStatsRow: some View {
        HStack(spacing: 12) {
            HomeStatPill(
                title: "Streak",
                value: "\(viewModel.streakDays)",
                icon: "flame.fill"
            )
            HomeStatPill(
                title: "Today",
                value: "\(entriesToday)",
                icon: "sun.horizon.fill"
            )
            HomeStatPill(
                title: "Month",
                value: "\(viewModel.monthlyEntries)",
                icon: "calendar"
            )
        }
    }

    private var primaryAddButton: some View {
        Button {
            showAddEntry = true
        } label: {
            HStack(spacing: 12) {
                Image(systemName: "plus.circle.fill")
                    .font(.title2)
                VStack(alignment: .leading, spacing: 2) {
                    Text("New gratitude entry")
                        .font(.headline)
                    Text("Capture a moment, a person, or a feeling")
                        .font(.caption)
                        .opacity(0.95)
                }
                Spacer()
                Image(systemName: "chevron.right")
                    .font(.subheadline.weight(.semibold))
                    .opacity(0.9)
            }
            .foregroundColor(.white)
            .padding(18)
            .frame(maxWidth: .infinity)
            .mindPrimaryButton(cornerRadius: 18)
        }
        .buttonStyle(.plain)
    }

    private var shortcutsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Explore")
                .font(.headline)
                .foregroundColor(.mindAccent)

            LazyVGrid(columns: [
                GridItem(.flexible(), spacing: 12),
                GridItem(.flexible(), spacing: 12)
            ], spacing: 12) {
                HomeShortcutTile(
                    title: "Journal",
                    subtitle: "All entries",
                    icon: "book.fill",
                    action: { selectedTab = 1 }
                )
                HomeShortcutTile(
                    title: "Calendar",
                    subtitle: "By day",
                    icon: "calendar",
                    action: { selectedTab = 2 }
                )
                HomeShortcutTile(
                    title: "Challenges",
                    subtitle: "Stay on track",
                    icon: "trophy.fill",
                    action: { selectedTab = 3 }
                )
                HomeShortcutTile(
                    title: "Statistics",
                    subtitle: "Insights",
                    icon: "chart.bar.fill",
                    action: { selectedTab = 4 }
                )
                HomeShortcutTile(
                    title: "Settings",
                    subtitle: "Legal & more",
                    icon: "gearshape.fill",
                    action: { selectedTab = 5 }
                )
            }
        }
    }

    private func quoteCard(_ quote: GratitudeQuote) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Image(systemName: "quote.opening")
                    .foregroundStyle(
                        LinearGradient(
                            colors: [Color.mindAccent, Color.mindAccent.opacity(0.65)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                Text("Quote of the day")
                    .font(.caption)
                    .foregroundColor(.mindMuted)
                Spacer()
            }

            Text(quote.text)
                .font(.body)
                .foregroundColor(.mindAccent)
                .italic()
                .fixedSize(horizontal: false, vertical: true)

            Text("— \(quote.author)")
                .font(.caption)
                .foregroundColor(.mindMuted)
        }
        .padding(18)
        .frame(maxWidth: .infinity, alignment: .leading)
        .mindElevatedCard(cornerRadius: 18, style: .accentTint)
    }

    private var recentSection: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack {
                Text("Recent moments")
                    .font(.headline)
                    .foregroundColor(.mindAccent)
                Spacer()
                Button("See all") {
                    selectedTab = 1
                }
                .font(.subheadline.weight(.semibold))
                .foregroundColor(.mindAccent)
            }

            if recentEntries.isEmpty {
                VStack(spacing: 12) {
                    Image(systemName: "leaf.circle")
                        .font(.system(size: 44))
                        .foregroundStyle(
                            LinearGradient(
                                colors: [Color.mindAccent.opacity(0.55), Color.mindAccent.opacity(0.25)],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .shadow(color: Color.mindAccent.opacity(0.15), radius: 8, x: 0, y: 4)
                    Text("No entries yet")
                        .font(.subheadline.weight(.medium))
                        .foregroundColor(.mindAccent)
                    Text("Start with your first gratitude above.")
                        .font(.caption)
                        .foregroundColor(.mindMuted)
                        .multilineTextAlignment(.center)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 28)
                .mindElevatedCard(cornerRadius: 18, style: .surface)
            } else {
                VStack(spacing: 12) {
                    ForEach(recentEntries) { entry in
                        Button {
                            selectedEntry = entry
                        } label: {
                            HomeRecentEntryRow(entry: entry)
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
        }
    }
}

// MARK: - Subviews

private struct HomeStatPill: View {
    let title: String
    let value: String
    let icon: String

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack(spacing: 6) {
                Image(systemName: icon)
                    .font(.caption)
                    .foregroundStyle(
                        LinearGradient(
                            colors: [Color.mindAccent, Color.mindAccent.opacity(0.7)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                Text(title)
                    .font(.caption2)
                    .foregroundColor(.mindMuted)
            }
            Text(value)
                .font(.title2.weight(.bold))
                .foregroundColor(.mindAccent)
                .minimumScaleFactor(0.8)
                .lineLimit(1)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(14)
        .mindElevatedCard(cornerRadius: 14, style: .surface)
    }
}

private struct HomeShortcutTile: View {
    let title: String
    let subtitle: String
    let icon: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(alignment: .leading, spacing: 8) {
                Image(systemName: icon)
                    .font(.title3)
                    .foregroundStyle(
                        LinearGradient(
                            colors: [Color.mindAccent, Color.mindAccent.opacity(0.75)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 40, height: 40)
                    .background(
                        LinearGradient(
                            colors: [Color.mindAccent.opacity(0.14), Color.mindAccent.opacity(0.05)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .clipShape(RoundedRectangle(cornerRadius: 11, style: .continuous))
                    .shadow(color: Color.mindAccent.opacity(0.12), radius: 6, x: 0, y: 3)

                Text(title)
                    .font(.subheadline.weight(.semibold))
                    .foregroundColor(.mindAccent)
                Text(subtitle)
                    .font(.caption2)
                    .foregroundColor(.mindMuted)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(14)
            .mindElevatedCard(cornerRadius: 14, style: .accentTint)
        }
        .buttonStyle(.plain)
    }
}

private struct HomeRecentEntryRow: View {
    let entry: GratitudeEntry

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Text(entry.category.emoji)
                .font(.title2)
                .shadow(color: Color.black.opacity(0.06), radius: 2, x: 0, y: 1)

            VStack(alignment: .leading, spacing: 4) {
                Text(entry.title)
                    .font(.subheadline.weight(.semibold))
                    .foregroundColor(.mindAccent)
                    .lineLimit(2)

                Text(entry.formattedDate)
                    .font(.caption2)
                    .foregroundColor(.mindMuted)

                Text(entry.preview)
                    .font(.caption)
                    .foregroundColor(.mindMuted)
                    .lineLimit(2)
            }

            Spacer(minLength: 8)

            Image(systemName: "chevron.right")
                .font(.caption.weight(.semibold))
                .foregroundStyle(
                    LinearGradient(
                        colors: [Color.mindAccent.opacity(0.55), Color.mindAccent.opacity(0.35)],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
        }
        .padding(14)
        .mindSoftLift(cornerRadius: 14)
    }
}

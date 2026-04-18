//
//  StatsView.swift
//  132MindSpace
//

import Charts
import SwiftUI

struct StatsView: View {
    @ObservedObject var viewModel: MindSpaceViewModel

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                        StatCard(
                            title: "Total entries",
                            value: "\(viewModel.totalEntries)",
                            icon: "book.fill",
                            color: .mindAccent
                        )
                        .frame(maxWidth: .infinity)

                        StatCard(
                            title: "Day streak",
                            value: "\(viewModel.streakDays)",
                            icon: "flame.fill",
                            color: .mindAccent
                        )
                        .frame(maxWidth: .infinity)

                        StatCard(
                            title: "Avg. words",
                            value: "\(viewModel.averageWords)",
                            icon: "doc.plaintext",
                            color: .mindAccent
                        )
                        .frame(maxWidth: .infinity)

                        StatCard(
                            title: "Activity",
                            value: String(format: "%.1f/wk", viewModel.averageEntriesPerWeek),
                            icon: "chart.line.uptrend.xyaxis",
                            color: .mindAccent
                        )
                        .frame(maxWidth: .infinity)
                    }
                    .padding(.horizontal)

                    VStack(alignment: .leading, spacing: 10) {
                        Text("Activity by day")
                            .font(.headline)
                            .foregroundColor(.mindAccent)

                        Chart {
                            ForEach(viewModel.weeklyActivity) { data in
                                BarMark(
                                    x: .value("Day", data.day),
                                    y: .value("Entries", data.count)
                                )
                                .foregroundStyle(LinearGradient.mindBarGradient)
                            }
                        }
                        .frame(height: 160)
                    }
                    .padding(18)
                    .mindElevatedCard(cornerRadius: 16, style: .surface)
                    .padding(.horizontal)

                    VStack(alignment: .leading, spacing: 10) {
                        Text("Top categories")
                            .font(.headline)
                            .foregroundColor(.mindAccent)

                        ForEach(viewModel.topCategories, id: \.0) { category, count in
                            HStack {
                                Text(category.emoji)
                                    .font(.title3)

                                Text(category.rawValue)
                                    .foregroundColor(.mindAccent)

                                Spacer()

                                Text("\(count)")
                                    .foregroundColor(.mindAccent)
                                    .bold()

                                Text("entries")
                                    .font(.caption)
                                    .foregroundColor(.mindMuted)
                            }
                            .padding(.vertical, 6)
                        }
                    }
                    .padding(18)
                    .mindElevatedCard(cornerRadius: 16, style: .accentTint)
                    .padding(.horizontal)

                    VStack(alignment: .leading, spacing: 10) {
                        Text("Top moods")
                            .font(.headline)
                            .foregroundColor(.mindAccent)

                        ForEach(viewModel.topMoods, id: \.0) { mood, count in
                            HStack {
                                Image(systemName: mood.icon)
                                    .foregroundStyle(
                                        LinearGradient(
                                            colors: [Color.mindAccent, Color.mindAccent.opacity(0.65)],
                                            startPoint: .topLeading,
                                            endPoint: .bottomTrailing
                                        )
                                    )
                                    .frame(width: 30)

                                Text(mood.rawValue)
                                    .foregroundColor(.mindAccent)

                                Spacer()

                                Text("\(count)")
                                    .foregroundColor(.mindAccent)
                                    .bold()
                            }
                            .padding(.vertical, 6)
                        }
                    }
                    .padding(18)
                    .mindElevatedCard(cornerRadius: 16, style: .accentTint)
                    .padding(.horizontal)
                }
                .padding(.vertical)
            }
            .mindScreenBackground()
            .navigationTitle("Statistics")
            .navigationBarTitleDisplayMode(.large)
        }
    }
}

//
//  EntriesFeedView.swift
//  132MindSpace
//

import SwiftUI

struct EntriesFeedView: View {
    @ObservedObject var viewModel: MindSpaceViewModel
    @State private var selectedEntry: GratitudeEntry?
    @State private var showAddEntrySheet = false

    private var greeting: String {
        let hour = Calendar.current.component(.hour, from: Date())
        switch hour {
        case 5..<12: return "Good morning"
        case 12..<17: return "Good afternoon"
        case 17..<22: return "Good evening"
        default: return "Hello"
        }
    }

    var body: some View {
        NavigationStack {
            List {
                Section {
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 12) {
                            StatCard(
                                title: "Total entries",
                                value: "\(viewModel.totalEntries)",
                                icon: "book.fill",
                                color: .mindAccent
                            )
                            .frame(width: 160)
                            StatCard(
                                title: "Day streak",
                                value: "\(viewModel.streakDays)",
                                icon: "flame.fill",
                                color: .mindAccent
                            )
                            .frame(width: 160)
                            StatCard(
                                title: "This month",
                                value: "\(viewModel.monthlyEntries)",
                                icon: "calendar",
                                color: .mindAccent
                            )
                            .frame(width: 160)
                            StatCard(
                                title: "Top category",
                                value: viewModel.topCategory?.rawValue ?? "—",
                                icon: "chart.bar.fill",
                                color: .mindAccent
                            )
                            .frame(width: 160)
                        }
                        .padding(.vertical, 4)
                    }
                    .listRowInsets(EdgeInsets(top: 8, leading: 0, bottom: 8, trailing: 0))
                    .listRowBackground(Color.clear)
                }

                if let quote = viewModel.todayQuote {
                    Section {
                        VStack(alignment: .leading, spacing: 4) {
                            HStack {
                                Image(systemName: "quote.opening")
                                    .foregroundColor(.mindAccent)
                                Text("Quote of the day")
                                    .font(.caption)
                                    .foregroundColor(.mindMuted)
                            }

                            Text(quote.text)
                                .font(.subheadline)
                                .foregroundColor(.mindAccent)
                                .italic()

                            Text("— \(quote.author)")
                                .font(.caption)
                                .foregroundColor(.mindMuted)
                        }
                        .padding(16)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .mindElevatedCard(cornerRadius: 16, style: .accentTint)
                    }
                    .listRowInsets(EdgeInsets(top: 8, leading: 16, bottom: 8, trailing: 16))
                    .listRowBackground(Color.clear)
                }

                Section {
                    Text("\(greeting). Capture a moment you are grateful for.")
                        .font(.subheadline)
                        .foregroundColor(.mindMuted)
                        .listRowBackground(Color.clear)
                        .listRowInsets(EdgeInsets(top: 4, leading: 16, bottom: 8, trailing: 16))
                }

                Section {
                    ForEach(viewModel.entries.sorted(by: { $0.date > $1.date })) { entry in
                        EntryCard(entry: entry)
                            .listRowInsets(EdgeInsets(top: 8, leading: 16, bottom: 8, trailing: 16))
                            .listRowSeparator(.hidden)
                            .listRowBackground(Color.mindBackground)
                            .contentShape(Rectangle())
                            .onTapGesture {
                                selectedEntry = entry
                            }
                            .swipeActions(edge: .trailing, allowsFullSwipe: true) {
                                Button(role: .destructive) {
                                    viewModel.deleteEntry(entry)
                                } label: {
                                    Label("Delete", systemImage: "trash")
                                }

                                Button {
                                    viewModel.toggleFavorite(entry)
                                } label: {
                                    Label("Favorite", systemImage: "star")
                                }
                                .tint(.mindAccent)
                            }
                    }

                    Button {
                        showAddEntrySheet = true
                    } label: {
                        Text("Add entry")
                            .fontWeight(.semibold)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .foregroundColor(.white)
                            .mindPrimaryButton(cornerRadius: 14)
                    }
                    .listRowInsets(EdgeInsets(top: 8, leading: 16, bottom: 16, trailing: 16))
                    .listRowBackground(Color.clear)
                    .buttonStyle(.plain)
                }
            }
            .listStyle(.plain)
            .scrollContentBackground(.hidden)
            .mindScreenBackground()
            .navigationBarTitleDisplayMode(.large)
            .navigationTitle("Journal")
            .sheet(isPresented: $showAddEntrySheet) {
                AddEntryView(viewModel: viewModel, editingEntry: nil)
            }
            .sheet(item: $selectedEntry) { item in
                EntryDetailView(viewModel: viewModel, entryId: item.id)
            }
        }
    }
}

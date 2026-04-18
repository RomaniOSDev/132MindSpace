//
//  EntryDetailView.swift
//  132MindSpace
//

import Combine
import SwiftUI

struct EntryDetailView: View {
    @ObservedObject var viewModel: MindSpaceViewModel
    let entryId: UUID

    @Environment(\.dismiss) private var dismiss
    @State private var showEditSheet = false
    @State private var showDeleteConfirmation = false

    private var entry: GratitudeEntry? {
        viewModel.entries.first(where: { $0.id == entryId })
    }

    var body: some View {
        NavigationStack {
            Group {
                if let current = entry {
                    ScrollView {
                        VStack(alignment: .leading, spacing: 16) {
                            header(entry: current)

                            VStack(alignment: .leading) {
                                Text(current.description)
                                    .font(.body)
                                    .foregroundColor(.mindAccent)
                                    .padding()
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .mindElevatedCard(cornerRadius: 14, style: .accentTint)
                            }
                            .padding(.horizontal)

                            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                                DetailBox(
                                    title: "Category",
                                    value: current.category.rawValue,
                                    icon: "folder.fill",
                                    color: .mindAccent
                                )

                                DetailBox(
                                    title: "Mood",
                                    value: current.mood.rawValue,
                                    icon: current.mood.icon,
                                    color: .mindAccent
                                )

                                if let location = current.location {
                                    DetailBox(
                                        title: "Place",
                                        value: location,
                                        icon: "location.fill",
                                        color: .mindAccent
                                    )
                                }
                            }
                            .padding(.horizontal)

                            if let people = current.people, !people.isEmpty {
                                VStack(alignment: .leading) {
                                    Text("People I'm grateful for")
                                        .font(.headline)
                                        .foregroundColor(.mindAccent)

                                    ScrollView(.horizontal, showsIndicators: false) {
                                        HStack {
                                            ForEach(people, id: \.self) { person in
                                                HStack {
                                                    Image(systemName: "person.circle.fill")
                                                        .foregroundColor(.mindAccent)
                                                    Text(person)
                                                        .foregroundColor(.mindAccent)
                                                }
                                                .padding(.horizontal, 12)
                                                .padding(.vertical, 8)
                                                .background(
                                                    LinearGradient(
                                                        colors: [Color.mindAccent.opacity(0.16), Color.mindAccent.opacity(0.06)],
                                                        startPoint: .topLeading,
                                                        endPoint: .bottomTrailing
                                                    )
                                                )
                                                .cornerRadius(20)
                                                .shadow(color: Color.mindAccent.opacity(0.12), radius: 4, x: 0, y: 2)
                                            }
                                        }
                                    }
                                }
                                .padding(.horizontal)
                            }

                            if !current.tags.isEmpty {
                                VStack(alignment: .leading) {
                                    Text("Tags")
                                        .font(.headline)
                                        .foregroundColor(.mindAccent)

                                    ScrollView(.horizontal, showsIndicators: false) {
                                        HStack {
                                            ForEach(current.tags, id: \.self) { tag in
                                                Text("#\(tag)")
                                                    .padding(.horizontal, 10)
                                                    .padding(.vertical, 5)
                                                    .background(
                                                        LinearGradient(
                                                            colors: [Color.mindAccent.opacity(0.14), Color.mindAccent.opacity(0.05)],
                                                            startPoint: .topLeading,
                                                            endPoint: .bottomTrailing
                                                        )
                                                    )
                                                    .foregroundColor(.mindAccent)
                                                    .cornerRadius(12)
                                                    .shadow(color: Color.mindAccent.opacity(0.1), radius: 3, x: 0, y: 1)
                                            }
                                        }
                                    }
                                }
                                .padding(.horizontal)
                            }

                            HStack(spacing: 12) {
                                Button("Edit") {
                                    showEditSheet = true
                                }
                                .fontWeight(.semibold)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .foregroundColor(.white)
                                .mindPrimaryButton(cornerRadius: 12)

                                Button("Delete") {
                                    showDeleteConfirmation = true
                                }
                                .fontWeight(.semibold)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .foregroundColor(.mindAccent)
                                .mindOutlinedButton(cornerRadius: 12)
                            }
                            .padding()
                        }
                    }
                    .mindScreenBackground()
                } else {
                    ProgressView()
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .mindScreenBackground()
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Close") {
                        dismiss()
                    }
                    .foregroundColor(.mindAccent)
                }
            }
            .sheet(isPresented: $showEditSheet) {
                if let entry = viewModel.entries.first(where: { $0.id == entryId }) {
                    AddEntryView(viewModel: viewModel, editingEntry: entry)
                }
            }
            .alert("Delete this entry?", isPresented: $showDeleteConfirmation) {
                Button("Cancel", role: .cancel) {}
                Button("Delete", role: .destructive) {
                    if let entry {
                        viewModel.deleteEntry(entry)
                    }
                    dismiss()
                }
            } message: {
                Text("This action cannot be undone.")
            }
            .onReceive(viewModel.$entries) { entries in
                if !entries.contains(where: { $0.id == entryId }) {
                    dismiss()
                }
            }
        }
    }

    private func header(entry: GratitudeEntry) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(alignment: .top) {
                ZStack {
                    Circle()
                        .fill(
                            LinearGradient(
                                colors: [Color.mindAccent.opacity(0.22), Color.mindAccent.opacity(0.08)],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .frame(width: 76, height: 76)
                        .shadow(color: Color.mindAccent.opacity(0.25), radius: 12, x: 0, y: 6)

                    Text(entry.category.emoji)
                        .font(.system(size: 44))
                }

                VStack(alignment: .leading, spacing: 4) {
                    Text(entry.title)
                        .font(.largeTitle)
                        .bold()
                        .foregroundColor(.mindAccent)

                    Text(entry.formattedDate)
                        .font(.subheadline)
                        .foregroundColor(.mindMuted)
                }

                Spacer()

                if entry.isFavorite {
                    Image(systemName: "star.fill")
                        .foregroundStyle(
                            LinearGradient(
                                colors: [Color.mindAccent, Color.mindAccent.opacity(0.65)],
                                startPoint: .top,
                                endPoint: .bottom
                            )
                        )
                        .font(.title2)
                        .shadow(color: Color.mindAccent.opacity(0.35), radius: 6, x: 0, y: 3)
                }
            }
        }
        .padding()
    }
}

//
//  AddEntryView.swift
//  132MindSpace
//

import SwiftUI

struct AddEntryView: View {
    @ObservedObject var viewModel: MindSpaceViewModel
    var editingEntry: GratitudeEntry?

    @Environment(\.dismiss) private var dismiss

    @State private var titleText = ""
    @State private var descriptionText = ""
    @State private var category: GratitudeCategory = .simpleJoy
    @State private var mood: GratitudeMood = .grateful
    @State private var location = ""
    @State private var people: [String] = []
    @State private var tagsString = ""
    @State private var isFavorite = false

    private var isEditing: Bool { editingEntry != nil }

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    TextField("Title", text: $titleText)
                        .foregroundColor(.mindAccent)
                        .tint(.mindAccent)

                    TextEditor(text: $descriptionText)
                        .frame(height: 120)
                        .foregroundColor(.mindAccent)
                        .tint(.mindAccent)
                }

                Section(header: Text("Details").foregroundColor(.mindMuted)) {
                    Picker("Category", selection: $category) {
                        ForEach(GratitudeCategory.allCases, id: \.self) { cat in
                            HStack {
                                Text(cat.emoji)
                                Text(cat.rawValue)
                            }
                            .tag(cat)
                        }
                    }
                    .tint(.mindAccent)

                    Picker("Mood", selection: $mood) {
                        ForEach(GratitudeMood.allCases, id: \.self) { m in
                            Label(m.rawValue, systemImage: m.icon).tag(m)
                        }
                    }
                    .tint(.mindAccent)

                    TextField("Place", text: $location)
                        .foregroundColor(.mindAccent)
                        .tint(.mindAccent)
                }

                Section(header: Text("People").foregroundColor(.mindMuted)) {
                    ForEach(people.indices, id: \.self) { index in
                        HStack {
                            TextField("Name", text: $people[index])
                                .foregroundColor(.mindAccent)

                            Button {
                                people.remove(at: index)
                            } label: {
                                Image(systemName: "minus.circle")
                                    .foregroundColor(.mindAccent)
                            }
                        }
                    }

                    Button("Add person") {
                        people.append("")
                    }
                    .foregroundColor(.mindAccent)
                }

                Section(header: Text("Tags").foregroundColor(.mindMuted)) {
                    TextField("Tags separated by commas", text: $tagsString)
                        .foregroundColor(.mindAccent)
                        .tint(.mindAccent)
                }

                Section {
                    Toggle("Add to favorites", isOn: $isFavorite)
                        .tint(.mindAccent)
                }
            }
            .foregroundColor(.mindAccent)
            .scrollContentBackground(.hidden)
            .mindScreenBackground()
            .navigationTitle(isEditing ? "Edit entry" : "New entry")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                    .foregroundColor(.mindAccent)
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        save()
                    }
                    .foregroundColor(.mindAccent)
                    .bold()
                }
            }
            .onAppear {
                if let e = editingEntry {
                    titleText = e.title
                    descriptionText = e.description
                    category = e.category
                    mood = e.mood
                    location = e.location ?? ""
                    people = e.people ?? []
                    tagsString = e.tags.joined(separator: ", ")
                    isFavorite = e.isFavorite
                }
            }
        }
    }

    private func save() {
        let tags = tagsString
            .split(separator: ",")
            .map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
            .filter { !$0.isEmpty }
        let peopleFiltered = people.map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }.filter { !$0.isEmpty }

        if let existing = editingEntry {
            let updated = GratitudeEntry(
                id: existing.id,
                date: existing.date,
                title: titleText,
                description: descriptionText,
                category: category,
                mood: mood,
                tags: tags,
                people: peopleFiltered.isEmpty ? nil : peopleFiltered,
                location: location.isEmpty ? nil : location,
                imageName: existing.imageName,
                isFavorite: isFavorite,
                createdAt: existing.createdAt
            )
            viewModel.updateEntry(updated)
        } else {
            let new = GratitudeEntry(
                id: UUID(),
                date: Date(),
                title: titleText,
                description: descriptionText,
                category: category,
                mood: mood,
                tags: tags,
                people: peopleFiltered.isEmpty ? nil : peopleFiltered,
                location: location.isEmpty ? nil : location,
                imageName: nil,
                isFavorite: isFavorite,
                createdAt: Date()
            )
            viewModel.addEntry(new)
        }
        dismiss()
    }
}

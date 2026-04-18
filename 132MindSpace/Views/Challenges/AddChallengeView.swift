//
//  AddChallengeView.swift
//  132MindSpace
//

import SwiftUI

struct AddChallengeView: View {
    @ObservedObject var viewModel: MindSpaceViewModel
    @Environment(\.dismiss) private var dismiss

    @State private var name = ""
    @State private var descriptionText = ""
    @State private var days = 7

    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Challenge").foregroundColor(.mindMuted)) {
                    TextField("Name", text: $name)
                        .foregroundColor(.mindAccent)
                        .tint(.mindAccent)

                    TextEditor(text: $descriptionText)
                        .frame(minHeight: 100)
                        .foregroundColor(.mindAccent)
                        .tint(.mindAccent)
                }

                Section(header: Text("Duration").foregroundColor(.mindMuted)) {
                    Stepper("Days: \(days)", value: $days, in: 1...365)
                        .foregroundColor(.mindAccent)
                }
            }
            .scrollContentBackground(.hidden)
            .mindScreenBackground()
            .foregroundColor(.mindAccent)
            .navigationTitle("New challenge")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                        .foregroundColor(.mindAccent)
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") { save() }
                        .foregroundColor(.mindAccent)
                        .bold()
                }
            }
        }
    }

    private func save() {
        let trimmedName = name.trimmingCharacters(in: .whitespacesAndNewlines)
        let trimmedDesc = descriptionText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmedName.isEmpty else { return }

        let challenge = GratitudeChallenge(
            id: UUID(),
            name: trimmedName,
            description: trimmedDesc,
            days: days,
            currentDay: 0,
            startDate: Date(),
            isActive: false,
            entries: []
        )
        viewModel.addChallenge(challenge)
        dismiss()
    }
}

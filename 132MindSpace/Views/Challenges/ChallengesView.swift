//
//  ChallengesView.swift
//  132MindSpace
//

import SwiftUI

struct ChallengesView: View {
    @ObservedObject var viewModel: MindSpaceViewModel
    @State private var showAddChallengeSheet = false

    var body: some View {
        NavigationStack {
            List {
                Section {
                    Button {
                        showAddChallengeSheet = true
                    } label: {
                        Text("New challenge")
                            .fontWeight(.semibold)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .foregroundColor(.white)
                            .mindPrimaryButton(cornerRadius: 14)
                    }
                    .listRowInsets(EdgeInsets(top: 8, leading: 16, bottom: 8, trailing: 16))
                    .listRowBackground(Color.clear)
                    .buttonStyle(.plain)
                }

                Section {
                    ForEach(viewModel.challenges) { challenge in
                        ChallengeCard(challenge: challenge)
                            .listRowInsets(EdgeInsets(top: 10, leading: 16, bottom: 10, trailing: 16))
                            .listRowSeparator(.hidden)
                            .listRowBackground(Color.clear)
                            .swipeActions(edge: .trailing, allowsFullSwipe: true) {
                                Button(role: .destructive) {
                                    viewModel.deleteChallenge(challenge)
                                } label: {
                                    Label("Delete", systemImage: "trash")
                                }

                                if !challenge.isActive {
                                    Button {
                                        viewModel.startChallenge(challenge)
                                    } label: {
                                        Label("Start", systemImage: "play.fill")
                                    }
                                    .tint(.mindAccent)
                                }
                            }
                    }
                }
            }
            .listStyle(.plain)
            .scrollContentBackground(.hidden)
            .mindScreenBackground()
            .navigationTitle("Gratitude challenges")
            .navigationBarTitleDisplayMode(.large)
            .sheet(isPresented: $showAddChallengeSheet) {
                AddChallengeView(viewModel: viewModel)
            }
        }
    }
}

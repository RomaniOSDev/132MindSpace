//
//  SettingsView.swift
//  132MindSpace
//

import StoreKit
import SwiftUI
import UIKit

struct SettingsView: View {
    var body: some View {
        NavigationStack {
            List {
                Section {
                    Button {
                        rateApp()
                    } label: {
                        HStack {
                            Image(systemName: "star.fill")
                                .foregroundStyle(
                                    LinearGradient(
                                        colors: [Color.mindAccent, Color.mindAccent.opacity(0.7)],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )
                                .frame(width: 28)
                            Text("Rate us")
                                .foregroundColor(.mindAccent)
                            Spacer()
                            Image(systemName: "chevron.right")
                                .font(.caption.weight(.semibold))
                                .foregroundColor(.mindMuted)
                        }
                    }
                } header: {
                    Text("Support")
                        .foregroundColor(.mindMuted)
                }

                Section {
                    Button {
                        openPolicy(.privacyPolicy)
                    } label: {
                        HStack {
                            Image(systemName: "hand.raised.fill")
                                .foregroundColor(.mindAccent)
                                .frame(width: 28)
                            Text("Privacy Policy")
                                .foregroundColor(.mindAccent)
                            Spacer()
                            Image(systemName: "chevron.right")
                                .font(.caption.weight(.semibold))
                                .foregroundColor(.mindMuted)
                        }
                    }

                    Button {
                        openPolicy(.termsOfUse)
                    } label: {
                        HStack {
                            Image(systemName: "doc.text.fill")
                                .foregroundColor(.mindAccent)
                                .frame(width: 28)
                            Text("Terms of Use")
                                .foregroundColor(.mindAccent)
                            Spacer()
                            Image(systemName: "chevron.right")
                                .font(.caption.weight(.semibold))
                                .foregroundColor(.mindMuted)
                        }
                    }
                } header: {
                    Text("Legal")
                        .foregroundColor(.mindMuted)
                }
            }
            .listStyle(.insetGrouped)
            .scrollContentBackground(.hidden)
            .mindScreenBackground()
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.large)
        }
    }

    private func openPolicy(_ link: AppExternalLink) {
        if let url = URL(string: link.rawValue) {
            UIApplication.shared.open(url)
        }
    }

    private func rateApp() {
        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene {
            SKStoreReviewController.requestReview(in: windowScene)
        }
    }
}

#Preview {
    SettingsView()
}

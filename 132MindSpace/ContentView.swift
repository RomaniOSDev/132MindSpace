//
//  ContentView.swift
//  132MindSpace
//

import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = MindSpaceViewModel()
    @State private var selectedTab = 0

    @AppStorage("mindspace_onboarding_completed") private var onboardingCompleted = false

    var body: some View {
        Group {
            if onboardingCompleted {
                mainTabView
            } else {
                OnboardingView(isCompleted: $onboardingCompleted)
            }
        }
    }

    private var mainTabView: some View {
        TabView(selection: $selectedTab) {
            HomeView(viewModel: viewModel, selectedTab: $selectedTab)
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }
                .tag(0)

            EntriesFeedView(viewModel: viewModel)
                .tabItem {
                    Label("Journal", systemImage: "book.fill")
                }
                .tag(1)

            CalendarView(viewModel: viewModel)
                .tabItem {
                    Label("Calendar", systemImage: "calendar")
                }
                .tag(2)

            ChallengesView(viewModel: viewModel)
                .tabItem {
                    Label("Challenges", systemImage: "trophy.fill")
                }
                .tag(3)

            StatsView(viewModel: viewModel)
                .tabItem {
                    Label("Statistics", systemImage: "chart.bar.fill")
                }
                .tag(4)

            SettingsView()
                .tabItem {
                    Label("Settings", systemImage: "gearshape.fill")
                }
                .tag(5)
        }
        .onAppear {
            viewModel.loadFromUserDefaults()
        }
        .tint(.mindAccent)
    }
}

#Preview("Main") {
    ContentView()
}

#Preview("Onboarding") {
    OnboardingView(isCompleted: .constant(false))
}

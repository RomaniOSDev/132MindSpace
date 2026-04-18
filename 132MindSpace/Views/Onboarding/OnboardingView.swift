//
//  OnboardingView.swift
//  132MindSpace
//

import SwiftUI

struct OnboardingView: View {
    @Binding var isCompleted: Bool

    @State private var page = 0

    private let pages: [OnboardingPageModel] = [
        OnboardingPageModel(
            title: "Capture what matters",
            subtitle: "Write down moments of joy, small wins, and people you appreciate. A few lines are enough.",
            icon: "heart.text.square.fill",
            accentSymbol: "sparkles"
        ),
        OnboardingPageModel(
            title: "See your rhythm",
            subtitle: "Follow streaks, moods, and categories over time. Your calendar and stats stay at a glance.",
            icon: "chart.line.uptrend.xyaxis",
            accentSymbol: "calendar"
        ),
        OnboardingPageModel(
            title: "Private by design",
            subtitle: "No sign-up. No cloud. Everything you write is stored on this device only.",
            icon: "lock.shield.fill",
            accentSymbol: "iphone"
        )
    ]

    var body: some View {
        ZStack {
            MindSpaceScreenBackground()
                .ignoresSafeArea()

            VStack(spacing: 0) {
                HStack {
                    Spacer()
                    Button("Skip") {
                        completeOnboarding()
                    }
                    .font(.subheadline.weight(.medium))
                    .foregroundColor(.mindMuted)
                    .padding(.trailing, 4)
                }
                .padding(.horizontal, 20)
                .padding(.top, 8)

                TabView(selection: $page) {
                    ForEach(0..<pages.count, id: \.self) { index in
                        OnboardingPageView(
                            model: pages[index],
                            step: index + 1,
                            totalSteps: pages.count
                        )
                        .tag(index)
                    }
                }
                .tabViewStyle(PageTabViewStyle(indexDisplayMode: .always))
                .animation(.easeInOut, value: page)

                bottomBar
                    .padding(.horizontal, 24)
                    .padding(.bottom, 32)
            }
        }
    }

    private var bottomBar: some View {
        VStack(spacing: 16) {
            if page < pages.count - 1 {
                Button {
                    withAnimation {
                        page += 1
                    }
                } label: {
                    Text("Continue")
                        .fontWeight(.semibold)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .foregroundColor(.white)
                        .mindPrimaryButton(cornerRadius: 16)
                }
                .buttonStyle(.plain)
            } else {
                Button {
                    completeOnboarding()
                } label: {
                    Text("Get started")
                        .fontWeight(.semibold)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .foregroundColor(.white)
                        .mindPrimaryButton(cornerRadius: 16)
                }
                .buttonStyle(.plain)
            }
        }
    }

    private func completeOnboarding() {
        isCompleted = true
    }
}

// MARK: - Page model

private struct OnboardingPageModel {
    let title: String
    let subtitle: String
    let icon: String
    let accentSymbol: String
}

// MARK: - Single page

private struct OnboardingPageView: View {
    let model: OnboardingPageModel
    let step: Int
    let totalSteps: Int

    var body: some View {
        VStack(spacing: 28) {
            Spacer(minLength: 12)

            ZStack {
                Circle()
                    .fill(
                        LinearGradient(
                            colors: [
                                Color.mindAccent.opacity(0.2),
                                Color.mindAccent.opacity(0.06)
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 140, height: 140)
                    .shadow(color: Color.mindAccent.opacity(0.25), radius: 20, x: 0, y: 12)

                Image(systemName: model.icon)
                    .font(.system(size: 56))
                    .foregroundStyle(
                        LinearGradient(
                            colors: [Color.mindAccent, Color.mindAccent.opacity(0.65)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .symbolRenderingMode(.hierarchical)
            }

            HStack(spacing: 8) {
                Image(systemName: model.accentSymbol)
                    .font(.caption.weight(.semibold))
                    .foregroundColor(.mindAccent.opacity(0.8))
                Text("Step \(step) of \(totalSteps)")
                    .font(.caption.weight(.semibold))
                    .foregroundColor(.mindMuted)
            }
            .opacity(0.9)

            VStack(spacing: 12) {
                Text(model.title)
                    .font(.title.bold())
                    .multilineTextAlignment(.center)
                    .foregroundColor(.mindAccent)

                Text(model.subtitle)
                    .font(.body)
                    .multilineTextAlignment(.center)
                    .foregroundColor(.mindMuted)
                    .fixedSize(horizontal: false, vertical: true)
                    .padding(.horizontal, 8)
            }
            .padding(.horizontal, 12)

            Spacer(minLength: 24)
        }
        .padding(.horizontal, 16)
    }
}

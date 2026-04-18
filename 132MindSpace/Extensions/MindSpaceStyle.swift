//
//  MindSpaceStyle.swift
//  132MindSpace
//

import SwiftUI

// MARK: - Screen

struct MindSpaceScreenBackground: View {
    var body: some View {
        ZStack {
            Color.mindBackground
            LinearGradient(
                colors: [
                    Color.mindAccent.opacity(0.13),
                    Color.mindAccent.opacity(0.04),
                    Color.mindBackground
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            RadialGradient(
                colors: [Color.mindAccent.opacity(0.08), Color.clear],
                center: .topTrailing,
                startRadius: 40,
                endRadius: 320
            )
            RadialGradient(
                colors: [Color.mindAccent.opacity(0.05), Color.clear],
                center: .bottomLeading,
                startRadius: 20,
                endRadius: 240
            )
        }
    }
}

extension View {
    func mindScreenBackground() -> some View {
        background(MindSpaceScreenBackground().ignoresSafeArea())
    }
}

// MARK: - Cards & depth

extension View {
    /// Raised card: light gradient fill, rim light, two-layer shadow.
    func mindElevatedCard(cornerRadius: CGFloat = 16, style: MindCardFill = .surface) -> some View {
        self
            .background {
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .fill(style.gradient)
            }
            .clipShape(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
            .overlay {
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .stroke(
                        LinearGradient(
                            colors: [
                                Color.white.opacity(0.95),
                                Color.mindAccent.opacity(0.18)
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ),
                        lineWidth: 1
                    )
            }
            .shadow(color: Color.black.opacity(0.07), radius: 10, x: 0, y: 5)
            .shadow(color: Color.mindAccent.opacity(0.12), radius: 22, x: 0, y: 12)
    }

    /// Softer depth for nested elements (pills, rows).
    func mindSoftLift(cornerRadius: CGFloat = 14) -> some View {
        self
            .background {
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .fill(
                        LinearGradient(
                            colors: [Color.white, Color.mindAccent.opacity(0.04)],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
            }
            .clipShape(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
            .overlay {
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .stroke(Color.mindAccent.opacity(0.12), lineWidth: 1)
            }
            .shadow(color: Color.black.opacity(0.05), radius: 6, x: 0, y: 3)
            .shadow(color: Color.mindAccent.opacity(0.06), radius: 12, x: 0, y: 6)
    }
}

enum MindCardFill {
    case surface
    case accentTint

    var gradient: LinearGradient {
        switch self {
        case .surface:
            LinearGradient(
                colors: [
                    Color.white,
                    Color(red: 0.97, green: 0.985, blue: 1.0)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        case .accentTint:
            LinearGradient(
                colors: [
                    Color.white,
                    Color.mindAccent.opacity(0.07)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        }
    }
}

// MARK: - Buttons

extension View {
    func mindPrimaryButton(cornerRadius: CGFloat = 14) -> some View {
        self
            .background {
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .fill(
                        LinearGradient(
                            colors: [
                                Color.mindAccent,
                                Color.mindAccent.opacity(0.78)
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
            }
            .clipShape(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
            .shadow(color: Color.mindAccent.opacity(0.4), radius: 14, x: 0, y: 7)
            .shadow(color: Color.black.opacity(0.08), radius: 6, x: 0, y: 3)
    }

    func mindOutlinedButton(cornerRadius: CGFloat = 14) -> some View {
        self
            .background {
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .fill(Color.white.opacity(0.85))
            }
            .overlay {
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .stroke(
                        LinearGradient(
                            colors: [Color.mindAccent.opacity(0.5), Color.mindAccent],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ),
                        lineWidth: 1.5
                    )
            }
            .shadow(color: Color.black.opacity(0.05), radius: 6, x: 0, y: 3)
    }
}

// MARK: - Chart

extension LinearGradient {
    static var mindBarGradient: LinearGradient {
        LinearGradient(
            colors: [
                Color.mindAccent.opacity(0.95),
                Color.mindAccent.opacity(0.45)
            ],
            startPoint: .bottom,
            endPoint: .top
        )
    }
}

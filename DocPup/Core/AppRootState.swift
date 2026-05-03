import SwiftUI

/// Drives high-level app flow (onboarding → paywall → main). In-memory only until persistence and RevenueCat ship.
final class AppRootState: ObservableObject {
    enum Phase: Equatable {
        case onboarding
        case paywall
        case main
    }

    @Published private(set) var phase: Phase

    init(previewPhase: Phase? = nil) {
        if let previewPhase {
            phase = previewPhase
        } else {
            phase = .onboarding
        }
    }

    func finishOnboarding() {
        phase = .paywall
    }

    /// Temporary UI-only unlock. Replace with RevenueCat premium / trial checks per project rules; do not ship hardcoded access.
    func unlockAfterPlaceholderPaywall() {
        phase = .main
    }
}

extension AppRootState {
    /// Called from onboarding when the user continues.
    func completeOnboardingFlow() {
        finishOnboarding()
    }
}

import SwiftUI

/// Chooses between onboarding, paywall, and the main app shell based on `AppRootState`.
struct RootView: View {
    @EnvironmentObject private var appRootState: AppRootState

    var body: some View {
        Group {
            switch appRootState.phase {
            case .onboarding:
                OnboardingView()
            case .paywall:
                PaywallView()
            case .main:
                NavigationStack {
                    HomeView()
                }
            }
        }
        .animation(.easeInOut(duration: 0.25), value: appRootState.phase)
    }
}

#Preview {
    RootView()
        .environmentObject(AppRootState(previewPhase: .main))
        .environmentObject(MockPetService())
}

import SwiftUI

/// First-run welcome: calm copy and a single continue action (no forms).
struct OnboardingView: View {
    @EnvironmentObject private var appRootState: AppRootState

    var body: some View {
        ZStack {
            AppColors.background.ignoresSafeArea()

            VStack(spacing: 32) {
                Spacer(minLength: 12)

                ZStack {
                    Circle()
                        .fill(AppColors.primarySoft)
                        .frame(width: 120, height: 120)
                    Image(systemName: "pawprint.fill")
                        .font(.system(size: 52, weight: .medium))
                        .foregroundStyle(AppColors.primary)
                }
                .accessibilityHidden(true)

                VStack(spacing: 14) {
                    Text("Welcome to DocPup")
                        .font(.title.weight(.bold))
                        .foregroundStyle(AppColors.textPrimary)
                        .multilineTextAlignment(.center)

                    Text("A cozy place to organize everything a vet, sitter, or emergency clinic might need—photos, contacts, notes, and more.")
                        .font(.body)
                        .foregroundStyle(AppColors.textSecondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 6)
                }

                CardContainer {
                    VStack(alignment: .leading, spacing: 12) {
                        labelRow("Friendly organizer", systemImage: "heart.fill")
                        labelRow("Calm, simple layouts", systemImage: "square.grid.2x2.fill")
                        labelRow("Built for real-life visits", systemImage: "cross.case.fill")
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
                .padding(.horizontal, 2)

                Spacer()

                PrimaryButton(title: "Continue") {
                    appRootState.completeOnboardingFlow()
                }

                Text("DocPup does not diagnose or replace your veterinarian.")
                    .font(.footnote)
                    .foregroundStyle(AppColors.textSecondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 8)

                Spacer(minLength: 8)
            }
            .padding(.horizontal, AppSpacing.screenHorizontal)
            .padding(.vertical, 20)
        }
    }

    private func labelRow(_ title: String, systemImage: String) -> some View {
        Label(title, systemImage: systemImage)
            .font(.subheadline.weight(.semibold))
            .foregroundStyle(AppColors.textPrimary)
            .labelStyle(.titleAndIcon)
            .tint(AppColors.primary)
    }
}

#Preview {
    OnboardingView()
        .environmentObject(AppRootState(previewPhase: .onboarding))
}

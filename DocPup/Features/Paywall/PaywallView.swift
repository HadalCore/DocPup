import SwiftUI

/// Placeholder paywall until RevenueCat: premium layout, session-only unlock.
struct PaywallView: View {
    @EnvironmentObject private var appRootState: AppRootState
    @State private var selectedPlan: Plan = .yearly

    private enum Plan {
        case monthly
        case yearly
    }

    var body: some View {
        ZStack {
            AppColors.background.ignoresSafeArea()

            ScrollView {
                VStack(spacing: AppSpacing.sectionGap + 6) {
                    VStack(spacing: 10) {
                        Text("DocPup")
                            .font(.title2.weight(.bold))
                            .foregroundStyle(AppColors.textPrimary)
                        Text("Premium pet health organizer")
                            .font(.subheadline.weight(.medium))
                            .foregroundStyle(AppColors.textSecondary)
                    }
                    .padding(.top, 8)

                    Text("Unlimited pets, medical notes, exports, and cloud sync—when those features ship.")
                        .font(.subheadline)
                        .foregroundStyle(AppColors.textSecondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 4)

                    VStack(spacing: AppSpacing.itemGap) {
                        planOption(
                            title: "Monthly",
                            subtitle: "Flexible",
                            price: "$X.XX / mo",
                            plan: .monthly,
                            highlighted: false
                        )
                        planOption(
                            title: "Yearly",
                            subtitle: "Best value",
                            price: "$XX / yr",
                            plan: .yearly,
                            highlighted: true
                        )
                    }

                    PrimaryButton(title: "Start 3-Day Free Trial") {
                        appRootState.unlockAfterPlaceholderPaywall()
                    }
                    .padding(.top, 4)

                    Text("RevenueCat will verify subscriptions later. For now this only unlocks the app for this session.")
                        .font(.caption)
                        .foregroundStyle(AppColors.textTertiary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 8)

                    Button("Restore purchases") {}
                        .font(.subheadline.weight(.medium))
                        .foregroundStyle(AppColors.textTertiary)
                        .disabled(true)
                        .padding(.bottom, 8)
                }
                .padding(.horizontal, AppSpacing.screenHorizontal)
                .padding(.vertical, 24)
            }
        }
    }

    private func planOption(title: String, subtitle: String, price: String, plan: Plan, highlighted: Bool) -> some View {
        let isSelected = selectedPlan == plan
        return Button {
            selectedPlan = plan
        } label: {
            HStack(alignment: .center) {
                VStack(alignment: .leading, spacing: 4) {
                    HStack(spacing: 6) {
                        Text(title)
                            .font(.headline.weight(.semibold))
                            .foregroundStyle(AppColors.textPrimary)
                        if highlighted {
                            Text("Popular")
                                .font(.caption2.weight(.bold))
                                .foregroundStyle(AppColors.textPrimary.opacity(0.85))
                                .padding(.horizontal, 8)
                                .padding(.vertical, 3)
                                .background(AppColors.secondarySoft)
                                .clipShape(Capsule())
                        }
                    }
                    Text(subtitle)
                        .font(.caption)
                        .foregroundStyle(AppColors.textSecondary)
                }
                Spacer()
                Text(price)
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(AppColors.primary)
            }
            .padding(AppSpacing.cardPadding)
            .background(AppColors.cardBackground)
            .clipShape(RoundedRectangle(cornerRadius: AppSpacing.cornerRadiusLarge, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: AppSpacing.cornerRadiusLarge, style: .continuous)
                    .stroke(
                        highlighted || isSelected ? AppColors.secondary : AppColors.cardStroke,
                        lineWidth: highlighted || isSelected ? 2 : 1
                    )
            )
            .shadow(color: AppColors.shadow, radius: highlighted ? 14 : 10, x: 0, y: highlighted ? 6 : 5)
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    PaywallView()
        .environmentObject(AppRootState(previewPhase: .paywall))
}

import SwiftUI

/// Tappable-style row card for pet detail sections (content is placeholder for now).
struct SectionCard: View {
    let section: PetDetailSection
    var detailAccessibilityHint: String = "Coming soon"

    var body: some View {
        CardContainer {
            HStack(alignment: .center, spacing: AppSpacing.itemGap + 4) {
                ZStack {
                    RoundedRectangle(cornerRadius: AppSpacing.cornerRadiusMedium, style: .continuous)
                        .fill(AppColors.primarySoft)
                        .frame(width: AppSpacing.iconWellSize, height: AppSpacing.iconWellSize)
                    Image(systemName: section.systemImage)
                        .font(.system(size: 20, weight: .semibold))
                        .foregroundStyle(AppColors.primary)
                }

                VStack(alignment: .leading, spacing: 5) {
                    Text(section.rawValue)
                        .font(.headline.weight(.semibold))
                        .foregroundStyle(AppColors.textPrimary)
                    Text(section.subtitle)
                        .font(.subheadline)
                        .foregroundStyle(AppColors.textSecondary)
                        .fixedSize(horizontal: false, vertical: true)
                }

                Spacer(minLength: 0)

                Image(systemName: "chevron.right")
                    .font(.footnote.weight(.semibold))
                    .foregroundStyle(AppColors.textTertiary)
            }
        }
        .accessibilityElement(children: .combine)
        .accessibilityHint(detailAccessibilityHint)
    }
}

#Preview {
    SectionCard(section: .medical)
        .padding()
        .background(AppColors.background)
}

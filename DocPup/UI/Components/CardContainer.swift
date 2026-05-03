import SwiftUI

/// Rounded card chrome: soft surface, gentle stroke, light elevation.
struct CardContainer<Content: View>: View {
    private let content: Content

    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    var body: some View {
        content
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(AppSpacing.cardPadding)
            .background(AppColors.cardBackground)
            .clipShape(RoundedRectangle(cornerRadius: AppSpacing.cornerRadiusLarge, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: AppSpacing.cornerRadiusLarge, style: .continuous)
                    .stroke(AppColors.cardStroke, lineWidth: 1)
            )
            .shadow(color: AppColors.shadow, radius: 14, x: 0, y: 6)
    }
}

#Preview {
    CardContainer {
        Text("Example card")
            .foregroundStyle(AppColors.textPrimary)
    }
    .padding()
    .background(AppColors.background)
}

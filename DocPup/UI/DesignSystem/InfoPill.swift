import SwiftUI

/// Small capsule for allergies, medications, or neutral hints.
struct InfoPill: View {
    enum Kind {
        case allergy
        case medication
        case neutral
    }

    let text: String
    let kind: Kind
    var systemImage: String?

    init(_ text: String, kind: Kind, systemImage: String? = nil) {
        self.text = text
        self.kind = kind
        self.systemImage = systemImage
    }

    var body: some View {
        HStack(spacing: 5) {
            if let systemImage {
                Image(systemName: systemImage)
                    .font(.caption2.weight(.semibold))
            }
            Text(text)
                .font(.caption.weight(.semibold))
        }
        .padding(.horizontal, 10)
        .padding(.vertical, 6)
        .background(backgroundColor)
        .foregroundStyle(foregroundColor)
        .clipShape(Capsule())
        .accessibilityElement(children: .combine)
    }

    private var backgroundColor: Color {
        switch kind {
        case .allergy:
            return AppColors.alertAllergy.opacity(0.22)
        case .medication:
            return AppColors.alertMedication.opacity(0.35)
        case .neutral:
            return AppColors.primarySoft
        }
    }

    private var foregroundColor: Color {
        switch kind {
        case .allergy:
            return AppColors.alertAllergy.opacity(0.95)
        case .medication:
            return AppColors.textPrimary.opacity(0.9)
        case .neutral:
            return AppColors.textSecondary
        }
    }
}

#Preview {
    VStack(spacing: 12) {
        InfoPill("Allergies", kind: .allergy, systemImage: "exclamationmark.triangle.fill")
        InfoPill("Medications", kind: .medication, systemImage: "pills.fill")
        InfoPill("All clear", kind: .neutral)
    }
    .padding()
    .background(AppColors.background)
}

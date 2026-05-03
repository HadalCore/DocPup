import SwiftUI

/// DocPup brand palette: calm, soft, premium (see `.cursor/rules.md`).
enum AppColors {
    /// Soft cream background `#FFF8F2`
    static let background = Color(hex: 0xFFF8F2)

    /// Soft blue primary `#6EC6FF`
    static let primary = Color(hex: 0x6EC6FF)

    /// Light tint for icon wells and highlights
    static let primarySoft = Color(hex: 0x6EC6FF).opacity(0.18)

    /// Mint secondary `#7ED9B7`
    static let secondary = Color(hex: 0x7ED9B7)

    static let secondarySoft = Color(hex: 0x7ED9B7).opacity(0.22)

    /// Dark soft gray for body text `#5F6B7A`
    static let textPrimary = Color(hex: 0x5F6B7A)

    static let textSecondary = Color(hex: 0x5F6B7A).opacity(0.68)

    static let textTertiary = Color(hex: 0x5F6B7A).opacity(0.42)

    /// Card surface (soft white on cream)
    static let cardBackground = Color(hex: 0xFFFCF9)

    static let cardStroke = Color(hex: 0x5F6B7A).opacity(0.08)

    /// Allergy alerts `#FF8A8A`
    static let alertAllergy = Color(hex: 0xFF8A8A)

    /// Medications / reminders `#FFD66B`
    static let alertMedication = Color(hex: 0xFFD66B)

    static let shadow = Color(hex: 0x5F6B7A).opacity(0.08)
}

extension Color {
    init(hex: UInt32, alpha: Double = 1) {
        let r = Double((hex >> 16) & 0xFF) / 255
        let g = Double((hex >> 8) & 0xFF) / 255
        let b = Double(hex & 0xFF) / 255
        self.init(.sRGB, red: r, green: g, blue: b, opacity: alpha)
    }
}

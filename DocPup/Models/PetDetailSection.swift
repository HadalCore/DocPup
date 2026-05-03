import Foundation

/// Sections shown on the pet detail screen (placeholders only—no forms yet).
enum PetDetailSection: String, CaseIterable, Identifiable {
    case overview = "Overview"
    case medical = "Medical"
    case tracking = "Tracking"
    case careTeam = "Care Team"
    case documents = "Documents"
    case export = "Export"

    var id: String { rawValue }

    var subtitle: String {
        switch self {
        case .overview:
            return "Basics, microchip, and quick facts."
        case .medical:
            return "Allergies, medications, and vaccines."
        case .tracking:
            return "Weight, habits, and reminders."
        case .careTeam:
            return "Vet contacts for visits and emergencies."
        case .documents:
            return "Labs, invoices, and photos."
        case .export:
            return "Share a packet for sitters or ER visits."
        }
    }

    var systemImage: String {
        switch self {
        case .overview: return "sparkles"
        case .medical: return "cross.case.fill"
        case .tracking: return "chart.line.uptrend.xyaxis"
        case .careTeam: return "person.3.fill"
        case .documents: return "doc.text.fill"
        case .export: return "square.and.arrow.up"
        }
    }
}

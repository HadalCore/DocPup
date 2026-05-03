import Foundation

// MARK: - Supporting types

enum PetSex: String, CaseIterable, Identifiable, Hashable, Codable {
    case female = "Female"
    case male = "Male"
    case unknown = "Prefer not to say"

    var id: String { rawValue }
}

enum SpayNeuterStatus: String, CaseIterable, Identifiable, Hashable, Codable {
    case altered = "Spayed / neutered"
    case intact = "Intact"
    case unknown = "Unknown"

    var id: String { rawValue }
}

// MARK: - Pet

/// Local-only pet profile used across home and detail screens.
struct Pet: Identifiable, Equatable, Hashable {
    let id: UUID
    var name: String
    var nickname: String
    var species: String
    var breed: String
    /// When set, used for age display; otherwise `ageDescription` is shown.
    var birthDate: Date?
    /// Free-text age (e.g. "4 years") when birthday is unknown.
    var ageDescription: String
    var sex: PetSex
    var spayNeuterStatus: SpayNeuterStatus
    var microchipNumber: String?
    var importantNotes: String?
    /// SF Symbol shown inside the photo circle until real photo upload exists.
    var photoSymbolName: String
    var hasAllergies: Bool
    var hasMedications: Bool
    var vaccinations: [VaccinationRecord]
    var vetContacts: [VetContact]

    var hasPrimaryVet: Bool {
        vetContacts.contains { $0.type == .primary }
    }

    /// Line shown on ID cards for age / birthday.
    var ageDisplayLine: String {
        if let birthDate {
            if birthDate > Date() {
                return "Birthday \(Self.mediumDateFormatter.string(from: birthDate))"
            }
            let years = Pet.calendar.dateComponents([.year], from: birthDate, to: Date()).year ?? 0
            if years > 0 {
                return "\(years) yr\(years == 1 ? "" : "s") old"
            }
            return "Born \(Self.mediumDateFormatter.string(from: birthDate))"
        }
        if ageDescription.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            return "Age not set"
        }
        return ageDescription
    }

    private static let calendar = Calendar.current
    private static let mediumDateFormatter: DateFormatter = {
        let f = DateFormatter()
        f.dateStyle = .medium
        f.timeStyle = .none
        return f
    }()
}

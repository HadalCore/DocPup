import Foundation

/// A single vaccine dose for a pet (local-only until Supabase).
struct VaccinationRecord: Identifiable, Equatable, Hashable {
    let id: UUID
    var vaccineName: String
    var dateGiven: Date
    var nextDueDate: Date?
    var vetOrClinicName: String
    var notes: String?

    static let listDateFormatter: DateFormatter = {
        let f = DateFormatter()
        f.dateStyle = .medium
        f.timeStyle = .none
        return f
    }()
}

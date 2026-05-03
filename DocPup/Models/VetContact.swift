import Foundation

enum VetContactType: String, CaseIterable, Identifiable, Hashable {
    case primary = "Primary vet"
    case emergency = "Emergency vet"
    case specialist = "Specialist"

    var id: String { rawValue }
}

/// A vet or clinic contact for a pet (local-only until Supabase).
struct VetContact: Identifiable, Equatable, Hashable {
    let id: UUID
    var name: String
    var clinicName: String
    var phone: String
    var email: String?
    var address: String?
    var type: VetContactType
}

import Foundation
import SwiftUI

/// Form state for add/edit pet; stays in memory until saved into `MockPetService`.
final class PetFormViewModel: ObservableObject {
    @Published var name: String
    @Published var nickname: String
    @Published var species: String
    @Published var breed: String
    @Published var knowsBirthday: Bool
    @Published var birthDate: Date
    @Published var ageDescription: String
    @Published var sex: PetSex
    @Published var spayNeuterStatus: SpayNeuterStatus
    @Published var microchipNumber: String
    @Published var importantNotes: String
    @Published var photoSymbolName: String

    /// `nil` when creating a new pet.
    private(set) var existingPetId: UUID?
    private let preserveAllergies: Bool
    private let preserveMedications: Bool
    private let preserveVaccinations: [VaccinationRecord]
    private let preserveVetContacts: [VetContact]

    init(pet: Pet?) {
        existingPetId = pet?.id
        preserveAllergies = pet?.hasAllergies ?? false
        preserveMedications = pet?.hasMedications ?? false
        preserveVaccinations = pet?.vaccinations ?? []
        preserveVetContacts = pet?.vetContacts ?? []
        if let pet {
            name = pet.name
            nickname = pet.nickname
            species = pet.species
            breed = pet.breed
            if let bd = pet.birthDate {
                knowsBirthday = true
                birthDate = bd
            } else {
                knowsBirthday = false
                birthDate = Calendar.current.date(byAdding: .year, value: -2, to: Date()) ?? Date()
            }
            ageDescription = pet.ageDescription
            sex = pet.sex
            spayNeuterStatus = pet.spayNeuterStatus
            microchipNumber = pet.microchipNumber ?? ""
            importantNotes = pet.importantNotes ?? ""
            photoSymbolName = pet.photoSymbolName
        } else {
            name = ""
            nickname = ""
            species = "Dog"
            breed = ""
            knowsBirthday = false
            birthDate = Calendar.current.date(byAdding: .year, value: -2, to: Date()) ?? Date()
            ageDescription = ""
            sex = .unknown
            spayNeuterStatus = .unknown
            microchipNumber = ""
            importantNotes = ""
            photoSymbolName = "pawprint.fill"
        }
    }

    var trimmedName: String {
        name.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    var canSave: Bool {
        !trimmedName.isEmpty
    }

    func buildPet() -> Pet? {
        guard canSave else { return nil }
        let chip = microchipNumber.trimmingCharacters(in: .whitespacesAndNewlines)
        let notes = importantNotes.trimmingCharacters(in: .whitespacesAndNewlines)
        return Pet(
            id: existingPetId ?? UUID(),
            name: trimmedName,
            nickname: nickname.trimmingCharacters(in: .whitespacesAndNewlines),
            species: species.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? "Pet" : species.trimmingCharacters(in: .whitespacesAndNewlines),
            breed: breed.trimmingCharacters(in: .whitespacesAndNewlines),
            birthDate: knowsBirthday ? birthDate : nil,
            ageDescription: knowsBirthday ? "" : ageDescription.trimmingCharacters(in: .whitespacesAndNewlines),
            sex: sex,
            spayNeuterStatus: spayNeuterStatus,
            microchipNumber: chip.isEmpty ? nil : chip,
            importantNotes: notes.isEmpty ? nil : notes,
            photoSymbolName: photoSymbolName,
            hasAllergies: preserveAllergies,
            hasMedications: preserveMedications,
            vaccinations: preserveVaccinations,
            vetContacts: preserveVetContacts
        )
    }

    static let photoSymbolOptions: [String] = [
        "dog.fill", "cat.fill", "pawprint.fill", "bird.fill", "tortoise.fill", "hare.fill",
    ]
}

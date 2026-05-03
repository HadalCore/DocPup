import Foundation
import SwiftUI

/// Supplies in-memory mock pets. Replace with Supabase-backed storage later.
final class MockPetService: ObservableObject {
    @Published private(set) var pets: [Pet]

    init(pets: [Pet] = MockPetService.defaultPets) {
        self.pets = pets
    }

    func pet(withId id: UUID) -> Pet? {
        pets.first { $0.id == id }
    }

    func addPet(_ pet: Pet) {
        pets.insert(pet, at: 0)
    }

    func updatePet(_ pet: Pet) {
        guard let index = pets.firstIndex(where: { $0.id == pet.id }) else { return }
        pets[index] = pet
    }

    func addVaccination(petId: UUID, record: VaccinationRecord) {
        guard let index = pets.firstIndex(where: { $0.id == petId }) else { return }
        var pet = pets[index]
        pet.vaccinations.append(record)
        pet.vaccinations.sort { $0.dateGiven > $1.dateGiven }
        pets[index] = pet
    }

    func addVetContact(petId: UUID, contact: VetContact) {
        guard let index = pets.firstIndex(where: { $0.id == petId }) else { return }
        var pet = pets[index]
        pet.vetContacts.append(contact)
        pets[index] = pet
    }

    private static let defaultPets: [Pet] = [
        Pet(
            id: UUID(uuidString: "AAAAAAAA-BBBB-CCCC-DDDD-EEEEEEEE0001")!,
            name: "Maple",
            nickname: "Maple Syrup",
            species: "Dog",
            breed: "Golden mix",
            birthDate: nil,
            ageDescription: "4 years",
            sex: .female,
            spayNeuterStatus: .altered,
            microchipNumber: "HomeAgain — on collar tag",
            importantNotes: nil,
            photoSymbolName: "dog.fill",
            hasAllergies: true,
            hasMedications: true,
            vaccinations: [
                VaccinationRecord(
                    id: UUID(uuidString: "BBBBBBBB-BBBB-BBBB-BBBB-BBBBBBBBBB01")!,
                    vaccineName: "Rabies",
                    dateGiven: Calendar.current.date(byAdding: .month, value: -10, to: Date()) ?? Date(),
                    nextDueDate: Calendar.current.date(byAdding: .month, value: 14, to: Date()),
                    vetOrClinicName: "Sunnyvale Animal Hospital",
                    notes: nil
                ),
            ],
            vetContacts: [
                VetContact(
                    id: UUID(uuidString: "CCCCCCCC-CCCC-CCCC-CCCC-CCCCCCCC0001")!,
                    name: "Dr. Kim Patel",
                    clinicName: "Sunnyvale Animal Hospital",
                    phone: "(555) 010-1001",
                    email: "frontdesk@sunnyvalevet.example",
                    address: "123 Oak St",
                    type: .primary
                ),
            ]
        ),
        Pet(
            id: UUID(uuidString: "AAAAAAAA-BBBB-CCCC-DDDD-EEEEEEEE0002")!,
            name: "Tofu",
            nickname: "Bean",
            species: "Cat",
            breed: "Domestic shorthair",
            birthDate: nil,
            ageDescription: "2 years",
            sex: .male,
            spayNeuterStatus: .altered,
            microchipNumber: "Not registered yet",
            importantNotes: nil,
            photoSymbolName: "cat.fill",
            hasAllergies: false,
            hasMedications: true,
            vaccinations: [],
            vetContacts: []
        ),
        Pet(
            id: UUID(uuidString: "AAAAAAAA-BBBB-CCCC-DDDD-EEEEEEEE0003")!,
            name: "Pepper",
            nickname: "Pep",
            species: "Dog",
            breed: "Cattle dog",
            birthDate: nil,
            ageDescription: "7 years",
            sex: .female,
            spayNeuterStatus: .altered,
            microchipNumber: "AKC Reunite",
            importantNotes: nil,
            photoSymbolName: "pawprint.fill",
            hasAllergies: true,
            hasMedications: false,
            vaccinations: [],
            vetContacts: []
        ),
    ]
}

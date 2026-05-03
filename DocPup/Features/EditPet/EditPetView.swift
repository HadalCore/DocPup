import SwiftUI

/// Updates an existing pet in the in-memory list.
struct EditPetView: View {
    @EnvironmentObject private var petService: MockPetService
    @Environment(\.dismiss) private var dismiss
    @StateObject private var model: PetFormViewModel

    init(pet: Pet) {
        _model = StateObject(wrappedValue: PetFormViewModel(pet: pet))
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: AppSpacing.sectionGap) {
                PetFormView(model: model)

                if !model.canSave {
                    Text("Add a name to save changes.")
                        .font(.footnote)
                        .foregroundStyle(AppColors.textTertiary)
                }

                PrimaryButton(title: "Save changes") {
                    guard let pet = model.buildPet() else { return }
                    petService.updatePet(pet)
                    dismiss()
                }
                .opacity(model.canSave ? 1 : 0.45)
                .disabled(!model.canSave)
            }
            .padding(.horizontal, AppSpacing.screenHorizontal)
            .padding(.vertical, AppSpacing.screenVertical)
        }
        .scrollIndicators(.hidden)
        .background(AppColors.background.ignoresSafeArea())
        .navigationTitle("Edit pet")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        EditPetView(
            pet: Pet(
                id: UUID(),
                name: "Maple",
                nickname: "Syrup",
                species: "Dog",
                breed: "Mix",
                birthDate: nil,
                ageDescription: "3 years",
                sex: .female,
                spayNeuterStatus: .altered,
                microchipNumber: nil,
                importantNotes: nil,
                photoSymbolName: "dog.fill",
                hasAllergies: false,
                hasMedications: false,
                vaccinations: [],
                vetContacts: []
            )
        )
        .environmentObject(MockPetService(pets: []))
    }
}

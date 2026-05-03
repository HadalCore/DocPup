import SwiftUI

/// Creates a new pet and appends it to the in-memory list.
struct AddPetView: View {
    @EnvironmentObject private var petService: MockPetService
    @Environment(\.dismiss) private var dismiss
    @StateObject private var model = PetFormViewModel(pet: nil)

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: AppSpacing.sectionGap) {
                PetFormView(model: model)

                if !model.canSave {
                    Text("Add a name to save this profile.")
                        .font(.footnote)
                        .foregroundStyle(AppColors.textTertiary)
                }

                PrimaryButton(title: "Save pet") {
                    guard let pet = model.buildPet() else { return }
                    petService.addPet(pet)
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
        .navigationTitle("Add pet")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        AddPetView()
            .environmentObject(MockPetService(pets: []))
    }
}

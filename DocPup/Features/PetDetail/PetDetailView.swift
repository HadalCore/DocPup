import SwiftUI

/// Placeholder detail layout: ID card plus section cards (no section forms yet).
struct PetDetailView: View {
    let petId: UUID
    @EnvironmentObject private var petService: MockPetService

    var body: some View {
        Group {
            if let pet = petService.pet(withId: petId) {
                detailScroll(pet: pet)
            } else {
                Text("This pet isn’t in your list anymore.")
                    .font(.body)
                    .foregroundStyle(AppColors.textSecondary)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(AppColors.background.ignoresSafeArea())
            }
        }
        .navigationTitle(petService.pet(withId: petId)?.name ?? "Pet")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                if let pet = petService.pet(withId: petId) {
                    NavigationLink {
                        EditPetView(pet: pet)
                    } label: {
                        Text("Edit")
                            .font(.body.weight(.semibold))
                            .foregroundStyle(AppColors.primary)
                    }
                }
            }
        }
    }

    private func detailScroll(pet: Pet) -> some View {
        ScrollView {
            VStack(alignment: .leading, spacing: AppSpacing.sectionGap) {
                PetIDCardView(pet: pet, style: .detailHeader)

                Text("What would you like to review?")
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(AppColors.textSecondary)
                    .padding(.top, 4)

                ForEach(PetDetailSection.allCases) { section in
                    sectionLink(section: section, petId: pet.id)
                }

                disclaimer
            }
            .padding(.horizontal, AppSpacing.screenHorizontal)
            .padding(.vertical, AppSpacing.screenVertical)
        }
        .scrollIndicators(.hidden)
        .background(AppColors.background.ignoresSafeArea())
    }

    @ViewBuilder
    private func sectionLink(section: PetDetailSection, petId: UUID) -> some View {
        switch section {
        case .medical:
            NavigationLink {
                PetMedicalHubView(petId: petId)
            } label: {
                SectionCard(section: section, detailAccessibilityHint: "Opens medical hub with vaccines.")
            }
            .buttonStyle(.plain)
        case .careTeam:
            NavigationLink {
                PetCareTeamView(petId: petId)
            } label: {
                SectionCard(section: section, detailAccessibilityHint: "Opens vet contacts.")
            }
            .buttonStyle(.plain)
        case .export:
            NavigationLink {
                PetExportView(petId: petId)
            } label: {
                SectionCard(section: section, detailAccessibilityHint: "Opens vet PDF export.")
            }
            .buttonStyle(.plain)
        default:
            SectionCard(section: section)
        }
    }

    private var disclaimer: some View {
        Text("DocPup helps you organize pet health information. It is not for diagnosis and does not replace care from a licensed veterinarian.")
            .font(.footnote)
            .foregroundStyle(AppColors.textSecondary)
            .padding(.top, 10)
            .accessibilityLabel("Disclaimer: not for diagnosis; not a substitute for a veterinarian.")
    }
}

#Preview {
    let p = Pet(
        id: UUID(),
        name: "Maple",
        nickname: "Maple Syrup",
        species: "Dog",
        breed: "Golden mix",
        birthDate: nil,
        ageDescription: "4 years",
        sex: .female,
        spayNeuterStatus: .altered,
        microchipNumber: nil,
        importantNotes: nil,
        photoSymbolName: "dog.fill",
        hasAllergies: true,
        hasMedications: false,
        vaccinations: [],
        vetContacts: []
    )
    NavigationStack {
        PetDetailView(petId: p.id)
    }
    .environmentObject(MockPetService(pets: [p]))
}

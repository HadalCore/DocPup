import SwiftUI

/// Care team hub: vet contacts for this pet.
struct PetCareTeamView: View {
    let petId: UUID
    @EnvironmentObject private var petService: MockPetService

    private var pet: Pet? { petService.pet(withId: petId) }

    var body: some View {
        Group {
            if let pet {
                ScrollView {
                    VStack(alignment: .leading, spacing: AppSpacing.sectionGap) {
                        vetContactsCard(pet: pet)
                    }
                    .padding(.horizontal, AppSpacing.screenHorizontal)
                    .padding(.vertical, AppSpacing.screenVertical)
                }
                .scrollIndicators(.hidden)
                .background(AppColors.background.ignoresSafeArea())
            } else {
                Text("Pet not found.")
                    .foregroundStyle(AppColors.textSecondary)
            }
        }
        .navigationTitle("Care team")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func vetContactsCard(pet: Pet) -> some View {
        CardContainer {
            VStack(alignment: .leading, spacing: AppSpacing.itemGap + 2) {
                HStack {
                    Label("Vet contacts", systemImage: "stethoscope")
                        .font(.headline.weight(.semibold))
                        .foregroundStyle(AppColors.textPrimary)
                        .tint(AppColors.primary)
                    Spacer()
                    NavigationLink {
                        AddVetContactView(petId: pet.id)
                    } label: {
                        Text("Add Vet")
                            .font(.subheadline.weight(.semibold))
                            .foregroundStyle(AppColors.primary)
                    }
                }

                if pet.vetContacts.isEmpty {
                    Text("Add your vet so everything is ready when you need it")
                        .font(.subheadline)
                        .foregroundStyle(AppColors.textSecondary)
                        .padding(.top, 4)
                } else {
                    VStack(spacing: 0) {
                        ForEach(Array(pet.vetContacts.enumerated()), id: \.element.id) { index, contact in
                            if index > 0 {
                                Divider().padding(.vertical, 8)
                            }
                            vetContactRow(contact)
                        }
                    }
                    .padding(.top, 4)
                }
            }
        }
    }

    private func vetContactRow(_ contact: VetContact) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack(alignment: .center, spacing: 8) {
                Text(contact.name)
                    .font(.body.weight(.semibold))
                    .foregroundStyle(AppColors.textPrimary)
                contactTypePill(contact.type)
            }
            Text(contact.clinicName)
                .font(.subheadline)
                .foregroundStyle(AppColors.textSecondary)
            Text(contact.phone)
                .font(.caption)
                .foregroundStyle(AppColors.textPrimary)
            if let email = contact.email, !email.isEmpty {
                Text(email)
                    .font(.caption)
                    .foregroundStyle(AppColors.textTertiary)
            }
            if let address = contact.address, !address.isEmpty {
                Text(address)
                    .font(.caption)
                    .foregroundStyle(AppColors.textTertiary)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private func contactTypePill(_ type: VetContactType) -> some View {
        InfoPill(type.rawValue, kind: .neutral, systemImage: "heart.text.square.fill")
    }
}

#Preview {
    let id = UUID(uuidString: "AAAAAAAA-BBBB-CCCC-DDDD-EEEEEEEE0001")!
    NavigationStack {
        PetCareTeamView(petId: id)
    }
    .environmentObject(MockPetService())
}

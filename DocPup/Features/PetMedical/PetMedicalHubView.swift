import SwiftUI

/// Medical hub: allergies & meds summaries (flags for now) plus vaccination list.
struct PetMedicalHubView: View {
    let petId: UUID
    @EnvironmentObject private var petService: MockPetService

    private var pet: Pet? { petService.pet(withId: petId) }

    var body: some View {
        Group {
            if let pet {
                ScrollView {
                    VStack(alignment: .leading, spacing: AppSpacing.sectionGap) {
                        allergiesCard(pet: pet)
                        medicationsCard(pet: pet)
                        vaccinesCard(pet: pet)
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
        .navigationTitle("Medical")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func allergiesCard(pet: Pet) -> some View {
        CardContainer {
            VStack(alignment: .leading, spacing: AppSpacing.itemGap) {
                Label("Allergies", systemImage: "exclamationmark.triangle.fill")
                    .font(.headline.weight(.semibold))
                    .foregroundStyle(AppColors.textPrimary)
                    .tint(AppColors.alertAllergy)
                if pet.hasAllergies {
                    Text("You’ve noted allergies for this pet. A full allergy log will live here in a future update — for now, keep details in Important notes on the pet profile.")
                        .font(.subheadline)
                        .foregroundStyle(AppColors.textSecondary)
                } else {
                    Text("No allergy list yet — when you track specifics, you can share them easily with your vet.")
                        .font(.subheadline)
                        .foregroundStyle(AppColors.textSecondary)
                }
            }
        }
    }

    private func medicationsCard(pet: Pet) -> some View {
        CardContainer {
            VStack(alignment: .leading, spacing: AppSpacing.itemGap) {
                Label("Medications", systemImage: "pills.fill")
                    .font(.headline.weight(.semibold))
                    .foregroundStyle(AppColors.textPrimary)
                    .tint(AppColors.primary)
                if pet.hasMedications {
                    Text("You’ve noted medications for this pet. A dedicated medication list is coming soon.")
                        .font(.subheadline)
                        .foregroundStyle(AppColors.textSecondary)
                } else {
                    Text("No medications logged yet — add prescriptions and supplements when you’re ready.")
                        .font(.subheadline)
                        .foregroundStyle(AppColors.textSecondary)
                }
            }
        }
    }

    private func vaccinesCard(pet: Pet) -> some View {
        CardContainer {
            VStack(alignment: .leading, spacing: AppSpacing.itemGap + 2) {
                HStack {
                    Label("Vaccines", systemImage: "syringe.fill")
                        .font(.headline.weight(.semibold))
                        .foregroundStyle(AppColors.textPrimary)
                        .tint(AppColors.primary)
                    Spacer()
                    NavigationLink {
                        AddVaccinationView(petId: pet.id)
                    } label: {
                        Text("Add Vaccine")
                            .font(.subheadline.weight(.semibold))
                            .foregroundStyle(AppColors.primary)
                    }
                }

                if pet.vaccinations.isEmpty {
                    Text("No vaccines recorded yet — keep your pup protected 🐾")
                        .font(.subheadline)
                        .foregroundStyle(AppColors.textSecondary)
                        .padding(.top, 4)
                } else {
                    VStack(spacing: 0) {
                        ForEach(Array(pet.vaccinations.enumerated()), id: \.element.id) { index, record in
                            if index > 0 {
                                Divider().padding(.vertical, 8)
                            }
                            vaccinationRow(record)
                        }
                    }
                    .padding(.top, 4)
                }
            }
        }
    }

    private func vaccinationRow(_ record: VaccinationRecord) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(record.vaccineName)
                .font(.body.weight(.semibold))
                .foregroundStyle(AppColors.textPrimary)
            Text("Given \(VaccinationRecord.listDateFormatter.string(from: record.dateGiven))")
                .font(.caption)
                .foregroundStyle(AppColors.textSecondary)
            if let next = record.nextDueDate {
                Text("Next due \(VaccinationRecord.listDateFormatter.string(from: next))")
                    .font(.caption.weight(.medium))
                    .foregroundStyle(AppColors.textPrimary)
            }
            if !record.vetOrClinicName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                Text(record.vetOrClinicName)
                    .font(.caption)
                    .foregroundStyle(AppColors.textTertiary)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

#Preview {
    let id = UUID(uuidString: "AAAAAAAA-BBBB-CCCC-DDDD-EEEEEEEE0001")!
    NavigationStack {
        PetMedicalHubView(petId: id)
    }
    .environmentObject(MockPetService())
}

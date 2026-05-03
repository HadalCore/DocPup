import SwiftUI

/// Add a vaccination record in memory for one pet.
struct AddVaccinationView: View {
    let petId: UUID
    @EnvironmentObject private var petService: MockPetService
    @Environment(\.dismiss) private var dismiss

    @State private var vaccineName = ""
    @State private var dateGiven = Date()
    @State private var hasNextDue = false
    @State private var nextDueDate = Calendar.current.date(byAdding: .year, value: 1, to: Date()) ?? Date()
    @State private var vetOrClinic = ""
    @State private var notes = ""

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: AppSpacing.sectionGap) {
                CardContainer {
                    VStack(alignment: .leading, spacing: AppSpacing.itemGap + 2) {
                        fieldLabel("Vaccine name")
                        TextField("e.g. Rabies, DHPP", text: $vaccineName)
                            .textFieldStyle(.plain)
                            .padding(12)
                            .background(AppColors.primarySoft.opacity(0.45))
                            .clipShape(RoundedRectangle(cornerRadius: AppSpacing.cornerRadiusSmall, style: .continuous))
                            .foregroundStyle(AppColors.textPrimary)

                        fieldLabel("Date given")
                        DatePicker("", selection: $dateGiven, displayedComponents: .date)
                            .labelsHidden()
                            .tint(AppColors.primary)

                        Toggle("Set next due date", isOn: $hasNextDue)
                            .tint(AppColors.primary)
                            .font(.subheadline.weight(.medium))
                            .foregroundStyle(AppColors.textPrimary)

                        if hasNextDue {
                            DatePicker("Next due", selection: $nextDueDate, displayedComponents: .date)
                                .tint(AppColors.primary)
                        }

                        fieldLabel("Vet or clinic")
                        TextField("Who gave the vaccine", text: $vetOrClinic)
                            .textFieldStyle(.plain)
                            .padding(12)
                            .background(AppColors.primarySoft.opacity(0.45))
                            .clipShape(RoundedRectangle(cornerRadius: AppSpacing.cornerRadiusSmall, style: .continuous))
                            .foregroundStyle(AppColors.textPrimary)

                        fieldLabel("Notes (optional)")
                        TextField("Anything else to remember", text: $notes, axis: .vertical)
                            .lineLimit(2 ... 5)
                            .textFieldStyle(.plain)
                            .padding(12)
                            .background(AppColors.primarySoft.opacity(0.45))
                            .clipShape(RoundedRectangle(cornerRadius: AppSpacing.cornerRadiusSmall, style: .continuous))
                            .foregroundStyle(AppColors.textPrimary)
                    }
                }

                if !canSave {
                    Text("Add a vaccine name to save.")
                        .font(.footnote)
                        .foregroundStyle(AppColors.textTertiary)
                }

                PrimaryButton(title: "Save vaccine") {
                    let trimmedNotes = notes.trimmingCharacters(in: .whitespacesAndNewlines)
                    let record = VaccinationRecord(
                        id: UUID(),
                        vaccineName: vaccineName.trimmingCharacters(in: .whitespacesAndNewlines),
                        dateGiven: dateGiven,
                        nextDueDate: hasNextDue ? nextDueDate : nil,
                        vetOrClinicName: vetOrClinic.trimmingCharacters(in: .whitespacesAndNewlines),
                        notes: trimmedNotes.isEmpty ? nil : trimmedNotes
                    )
                    petService.addVaccination(petId: petId, record: record)
                    dismiss()
                }
                .opacity(canSave ? 1 : 0.45)
                .disabled(!canSave)
            }
            .padding(.horizontal, AppSpacing.screenHorizontal)
            .padding(.vertical, AppSpacing.screenVertical)
        }
        .scrollIndicators(.hidden)
        .background(AppColors.background.ignoresSafeArea())
        .navigationTitle("Add vaccine")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var canSave: Bool {
        !vaccineName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    private func fieldLabel(_ title: String) -> some View {
        Text(title)
            .font(.caption.weight(.semibold))
            .foregroundStyle(AppColors.textSecondary)
    }
}

#Preview {
    NavigationStack {
        AddVaccinationView(petId: UUID())
    }
    .environmentObject(MockPetService(pets: []))
}

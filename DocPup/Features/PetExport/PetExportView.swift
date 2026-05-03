import SwiftUI

/// One-pet vet PDF export (local generation only).
struct PetExportView: View {
    let petId: UUID
    @EnvironmentObject private var petService: MockPetService

    @State private var isGenerating = false
    @State private var sharePayload: SharePayload?
    @State private var errorMessage: String?

    var body: some View {
        Group {
            if let pet = petService.pet(withId: petId) {
                content(pet: pet)
            } else {
                Text("This pet isn’t in your list anymore.")
                    .font(.body)
                    .foregroundStyle(AppColors.textSecondary)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
        }
        .background(AppColors.background.ignoresSafeArea())
        .navigationTitle("Export")
        .navigationBarTitleDisplayMode(.inline)
        .sheet(item: $sharePayload) { payload in
            ActivityShareSheet(activityItems: [payload.url])
        }
        .alert("Couldn’t create PDF", isPresented: Binding(
            get: { errorMessage != nil },
            set: { if !$0 { errorMessage = nil } }
        )) {
            Button("OK", role: .cancel) { errorMessage = nil }
        } message: {
            Text(errorMessage ?? "")
        }
    }

    private func content(pet: Pet) -> some View {
        ScrollView {
            VStack(alignment: .leading, spacing: AppSpacing.sectionGap) {
                CardContainer {
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Create a clean health summary to share with your vet.")
                            .font(.body)
                            .foregroundStyle(AppColors.textPrimary)
                            .fixedSize(horizontal: false, vertical: true)
                        Text("Includes overview, alerts, vaccines, and vet contacts from this profile.")
                            .font(.subheadline)
                            .foregroundStyle(AppColors.textSecondary)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                }

                PrimaryButton(title: "Generate Vet PDF") {
                    generateAndShare(pet: pet)
                }
                .disabled(isGenerating)
                .opacity(isGenerating ? 0.55 : 1)

                if isGenerating {
                    Text("Building PDF…")
                        .font(.footnote.weight(.medium))
                        .foregroundStyle(AppColors.textSecondary)
                        .frame(maxWidth: .infinity)
                }
            }
            .padding(.horizontal, AppSpacing.screenHorizontal)
            .padding(.vertical, AppSpacing.screenVertical)
        }
        .scrollIndicators(.hidden)
    }

    private func generateAndShare(pet: Pet) {
        guard !isGenerating else { return }
        isGenerating = true
        errorMessage = nil
        Task { @MainActor in
            defer { isGenerating = false }
            do {
                let url = try PetPDFExportService.generateVetSummaryPDF(for: pet)
                sharePayload = SharePayload(url: url)
            } catch {
                errorMessage = "Something went wrong while creating the file. Please try again."
            }
        }
    }
}

private struct SharePayload: Identifiable {
    let id = UUID()
    let url: URL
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
        PetExportView(petId: p.id)
    }
    .environmentObject(MockPetService(pets: [p]))
}

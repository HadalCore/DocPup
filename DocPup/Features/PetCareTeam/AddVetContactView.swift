import SwiftUI

/// Add a vet contact in memory for one pet.
struct AddVetContactView: View {
    let petId: UUID
    @EnvironmentObject private var petService: MockPetService
    @Environment(\.dismiss) private var dismiss

    @State private var name = ""
    @State private var clinicName = ""
    @State private var phone = ""
    @State private var email = ""
    @State private var address = ""
    @State private var type: VetContactType = .primary

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: AppSpacing.sectionGap) {
                CardContainer {
                    VStack(alignment: .leading, spacing: AppSpacing.itemGap + 2) {
                        textFieldBlock("Name", text: $name, prompt: "Dr. name or contact")
                        textFieldBlock("Clinic name", text: $clinicName, prompt: "Clinic or hospital")
                        textFieldBlock("Phone", text: $phone, prompt: "Best number to call")
                        textFieldBlock("Email (optional)", text: $email, prompt: "Optional")

                        VStack(alignment: .leading, spacing: 6) {
                            Text("Address (optional)")
                                .font(.caption.weight(.semibold))
                                .foregroundStyle(AppColors.textSecondary)
                            TextField("Street, city", text: $address, axis: .vertical)
                                .lineLimit(2 ... 4)
                                .textFieldStyle(.plain)
                                .padding(12)
                                .background(AppColors.primarySoft.opacity(0.45))
                                .clipShape(RoundedRectangle(cornerRadius: AppSpacing.cornerRadiusSmall, style: .continuous))
                                .foregroundStyle(AppColors.textPrimary)
                        }

                        VStack(alignment: .leading, spacing: 6) {
                            Text("Contact type")
                                .font(.caption.weight(.semibold))
                                .foregroundStyle(AppColors.textSecondary)
                            Picker("Type", selection: $type) {
                                ForEach(VetContactType.allCases) { t in
                                    Text(t.rawValue).tag(t)
                                }
                            }
                            .pickerStyle(.menu)
                            .tint(AppColors.primary)
                            .padding(12)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(AppColors.primarySoft.opacity(0.45))
                            .clipShape(RoundedRectangle(cornerRadius: AppSpacing.cornerRadiusSmall, style: .continuous))
                            .foregroundStyle(AppColors.textPrimary)
                        }
                    }
                }

                if !canSave {
                    Text("Name, clinic, and phone help your sitter or ER team reach someone quickly.")
                        .font(.footnote)
                        .foregroundStyle(AppColors.textTertiary)
                }

                PrimaryButton(title: "Save contact") {
                    let e = email.trimmingCharacters(in: .whitespacesAndNewlines)
                    let a = address.trimmingCharacters(in: .whitespacesAndNewlines)
                    let contact = VetContact(
                        id: UUID(),
                        name: name.trimmingCharacters(in: .whitespacesAndNewlines),
                        clinicName: clinicName.trimmingCharacters(in: .whitespacesAndNewlines),
                        phone: phone.trimmingCharacters(in: .whitespacesAndNewlines),
                        email: e.isEmpty ? nil : e,
                        address: a.isEmpty ? nil : a,
                        type: type
                    )
                    petService.addVetContact(petId: petId, contact: contact)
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
        .navigationTitle("Add vet")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var canSave: Bool {
        let n = name.trimmingCharacters(in: .whitespacesAndNewlines)
        let c = clinicName.trimmingCharacters(in: .whitespacesAndNewlines)
        let p = phone.trimmingCharacters(in: .whitespacesAndNewlines)
        return !n.isEmpty && !c.isEmpty && !p.isEmpty
    }

    private func textFieldBlock(_ title: String, text: Binding<String>, prompt: String) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.caption.weight(.semibold))
                .foregroundStyle(AppColors.textSecondary)
            TextField(prompt, text: text)
                .textFieldStyle(.plain)
                .padding(12)
                .background(AppColors.primarySoft.opacity(0.45))
                .clipShape(RoundedRectangle(cornerRadius: AppSpacing.cornerRadiusSmall, style: .continuous))
                .foregroundStyle(AppColors.textPrimary)
        }
    }
}

#Preview {
    NavigationStack {
        AddVetContactView(petId: UUID())
    }
    .environmentObject(MockPetService(pets: []))
}

import SwiftUI

/// Shared grouped form for add and edit pet (local only, no image upload yet).
struct PetFormView: View {
    @ObservedObject var model: PetFormViewModel

    var body: some View {
        VStack(alignment: .leading, spacing: AppSpacing.sectionGap) {
            photoSection
            basicsSection
            ageSection
            identitySection
            optionalSection
        }
    }

    // MARK: - Sections (each wrapped in CardContainer)

    private var photoSection: some View {
        CardContainer {
            VStack(alignment: .leading, spacing: AppSpacing.itemGap) {
                sectionHeader("Profile photo", hint: "Placeholder icons for now")
                HStack(spacing: 10) {
                    ForEach(PetFormViewModel.photoSymbolOptions, id: \.self) { symbol in
                        Button {
                            model.photoSymbolName = symbol
                        } label: {
                            ZStack {
                                Circle()
                                    .fill(model.photoSymbolName == symbol ? AppColors.secondarySoft : AppColors.primarySoft)
                                    .frame(width: 52, height: 52)
                                Image(systemName: symbol)
                                    .font(.title3)
                                    .foregroundStyle(AppColors.primary)
                            }
                            .overlay(
                                Circle()
                                    .stroke(model.photoSymbolName == symbol ? AppColors.secondary : Color.clear, lineWidth: 2)
                            )
                        }
                        .buttonStyle(.plain)
                        .accessibilityLabel("Choose \(symbol) avatar")
                    }
                }
            }
        }
    }

    private var basicsSection: some View {
        CardContainer {
            VStack(alignment: .leading, spacing: AppSpacing.itemGap + 2) {
                sectionHeader("Basics", hint: nil)
                labeledField("Name", text: $model.name, prompt: "Required")
                labeledField("Nickname", text: $model.nickname, prompt: "Optional")
                labeledField("Species", text: $model.species, prompt: "e.g. Dog, Cat")
                labeledField("Breed", text: $model.breed, prompt: "Optional")
            }
        }
    }

    private var ageSection: some View {
        CardContainer {
            VStack(alignment: .leading, spacing: AppSpacing.itemGap + 2) {
                sectionHeader("Age", hint: "Birthday or a short description")
                Toggle("I know their birthday", isOn: $model.knowsBirthday)
                    .tint(AppColors.primary)
                    .font(.subheadline.weight(.medium))
                    .foregroundStyle(AppColors.textPrimary)

                if model.knowsBirthday {
                    DatePicker("Birthday", selection: $model.birthDate, displayedComponents: .date)
                        .tint(AppColors.primary)
                        .foregroundStyle(AppColors.textPrimary)
                } else {
                    labeledField("Age description", text: $model.ageDescription, prompt: "e.g. 4 years, 6 months")
                }
            }
        }
    }

    private var identitySection: some View {
        CardContainer {
            VStack(alignment: .leading, spacing: AppSpacing.itemGap + 2) {
                sectionHeader("Details", hint: nil)
                menuPicker(title: "Sex", selection: $model.sex)
                menuPicker(title: "Spayed / neutered", selection: $model.spayNeuterStatus)
            }
        }
    }

    private func menuPicker(title: String, selection: Binding<PetSex>) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.caption.weight(.semibold))
                .foregroundStyle(AppColors.textSecondary)
            Picker(title, selection: selection) {
                ForEach(PetSex.allCases) { value in
                    Text(value.rawValue).tag(value)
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

    private func menuPicker(title: String, selection: Binding<SpayNeuterStatus>) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.caption.weight(.semibold))
                .foregroundStyle(AppColors.textSecondary)
            Picker(title, selection: selection) {
                ForEach(SpayNeuterStatus.allCases) { value in
                    Text(value.rawValue).tag(value)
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

    private var optionalSection: some View {
        CardContainer {
            VStack(alignment: .leading, spacing: AppSpacing.itemGap + 2) {
                sectionHeader("Optional", hint: "Helps your vet during visits")
                labeledField("Microchip number", text: $model.microchipNumber, prompt: "Optional")
                VStack(alignment: .leading, spacing: 6) {
                    Text("Important notes")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(AppColors.textSecondary)
                    TextField("Allergies, conditions, or anything to remember", text: $model.importantNotes, axis: .vertical)
                        .lineLimit(3 ... 6)
                        .textFieldStyle(.plain)
                        .padding(12)
                        .background(AppColors.primarySoft.opacity(0.45))
                        .clipShape(RoundedRectangle(cornerRadius: AppSpacing.cornerRadiusSmall, style: .continuous))
                        .foregroundStyle(AppColors.textPrimary)
                }
            }
        }
    }

    private func sectionHeader(_ title: String, hint: String?) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title)
                .font(.headline.weight(.semibold))
                .foregroundStyle(AppColors.textPrimary)
            if let hint {
                Text(hint)
                    .font(.caption)
                    .foregroundStyle(AppColors.textTertiary)
            }
        }
    }

    private func labeledField(_ title: String, text: Binding<String>, prompt: String) -> some View {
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
    ScrollView {
        PetFormView(model: PetFormViewModel(pet: nil))
            .padding()
    }
    .background(AppColors.background)
}

import SwiftUI

/// Pet summary tile: photo, name, nickname, and small alert pills.
struct PetIDCardView: View {
    let pet: Pet
    var style: Style = .grid

    enum Style {
        case grid
        case detailHeader
    }

    var body: some View {
        CardContainer {
            HStack(alignment: .center, spacing: AppSpacing.sectionGap) {
                photo

                VStack(alignment: .leading, spacing: 7) {
                    Text(pet.name)
                        .font(style == .detailHeader ? .title2.weight(.bold) : .title3.weight(.bold))
                        .foregroundStyle(AppColors.textPrimary)
                    Text(pet.nickname)
                        .font(.subheadline)
                        .foregroundStyle(AppColors.textSecondary)

                    if style == .detailHeader {
                        Text("\(pet.species) · \(pet.breed) · \(pet.ageDisplayLine)")
                            .font(.footnote.weight(.medium))
                            .foregroundStyle(AppColors.textSecondary)
                    }

                    alertRow
                    vetIndicator
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
        .contentShape(RoundedRectangle(cornerRadius: AppSpacing.cornerRadiusLarge, style: .continuous))
    }

    private var photo: some View {
        let size = style == .detailHeader ? AppSpacing.petPhotoDetail : AppSpacing.petPhotoGrid
        return ZStack {
            Circle()
                .fill(AppColors.primarySoft)
                .frame(width: size, height: size)
            Image(systemName: pet.photoSymbolName)
                .font(.system(size: style == .detailHeader ? 34 : 28, weight: .medium))
                .foregroundStyle(AppColors.primary)
        }
        .accessibilityHidden(true)
    }

    private var alertRow: some View {
        HStack(spacing: AppSpacing.itemGap) {
            if pet.hasAllergies {
                InfoPill("Allergies", kind: .allergy, systemImage: "exclamationmark.triangle.fill")
            }
            if pet.hasMedications {
                InfoPill("Medications", kind: .medication, systemImage: "pills.fill")
            }
            if !pet.hasAllergies && !pet.hasMedications {
                Text("No meds or allergy flags yet — add details anytime 🐾")
                    .font(.caption)
                    .foregroundStyle(AppColors.textTertiary)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .padding(.top, 2)
    }

    @ViewBuilder
    private var vetIndicator: some View {
        if style == .grid && pet.hasPrimaryVet {
            HStack(spacing: 6) {
                Image(systemName: "stethoscope")
                    .font(.caption2.weight(.semibold))
                    .foregroundStyle(AppColors.textTertiary)
                Text("Vet added")
                    .font(.caption2.weight(.semibold))
                    .foregroundStyle(AppColors.textTertiary)
            }
            .padding(.top, 4)
            .accessibilityElement(children: .combine)
            .accessibilityLabel("Primary vet contact on file")
        }
    }
}

#Preview {
    ScrollView {
        PetIDCardView(
            pet: Pet(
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
                hasMedications: true,
                vaccinations: [],
                vetContacts: []
            ),
            style: .detailHeader
        )
        .padding()
    }
    .background(AppColors.background)
}

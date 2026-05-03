import SwiftUI

/// Lists all pets as cards and navigates to detail.
struct HomeView: View {
    @EnvironmentObject private var petService: MockPetService

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: AppSpacing.sectionGap) {
                header

                if petService.pets.isEmpty {
                    emptyState
                } else {
                    ForEach(petService.pets) { pet in
                        NavigationLink(value: pet) {
                            PetIDCardView(pet: pet, style: .grid)
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
            .padding(.horizontal, AppSpacing.screenHorizontal)
            .padding(.vertical, AppSpacing.screenVertical)
        }
        .scrollIndicators(.hidden)
        .background(AppColors.background.ignoresSafeArea())
        .navigationTitle("DocPup")
        .navigationBarTitleDisplayMode(.large)
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                NavigationLink {
                    AddPetView()
                } label: {
                    Text("Add Pet")
                        .font(.body.weight(.semibold))
                        .foregroundStyle(AppColors.primary)
                }
            }
        }
        .navigationDestination(for: Pet.self) { pet in
            PetDetailView(petId: pet.id)
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Your pets")
                .font(.title2.weight(.bold))
                .foregroundStyle(AppColors.textPrimary)
            Text("Keep profiles ready for the vet, sitter, or an emergency visit.")
                .font(.subheadline)
                .foregroundStyle(AppColors.textSecondary)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(.bottom, 4)
    }

    private var emptyState: some View {
        VStack(alignment: .leading, spacing: AppSpacing.itemGap) {
            Text("No pets yet — your first profile goes here 🐾")
                .font(.body.weight(.medium))
                .foregroundStyle(AppColors.textPrimary)
            Text("No records yet — you can add them anytime once pet profiles are ready.")
                .font(.subheadline)
                .foregroundStyle(AppColors.textSecondary)
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(AppSpacing.cardPadding + 4)
        .background(AppColors.cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: AppSpacing.cornerRadiusLarge, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: AppSpacing.cornerRadiusLarge, style: .continuous)
                .stroke(AppColors.cardStroke, lineWidth: 1)
        )
        .shadow(color: AppColors.shadow, radius: 12, x: 0, y: 5)
        .padding(.top, 4)
    }
}

#Preview {
    NavigationStack {
        HomeView()
    }
    .environmentObject(MockPetService())
}

#Preview("Empty") {
    NavigationStack {
        HomeView()
    }
    .environmentObject(MockPetService(pets: []))
}

import SwiftUI

@main
struct DocPupApp: App {
    @StateObject private var appRootState = AppRootState()
    @StateObject private var petService = MockPetService()

    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(appRootState)
                .environmentObject(petService)
        }
    }
}

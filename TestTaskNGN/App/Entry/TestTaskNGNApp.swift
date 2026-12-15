import SwiftUI

@main
struct TestTaskNGNApp: App {
    var body: some Scene {
        WindowGroup {
            RootView()
                .environment(\.dependencies, .live)
                .preferredColorScheme(.light)
        }
    }
}

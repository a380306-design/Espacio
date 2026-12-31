import SwiftUI

@main
struct EspacioApp: App {
    @State private var library = PhotoLibrary()

    var body: some Scene {
        WindowGroup {
            SummaryView()
                .environment(library)
        }
    }
}

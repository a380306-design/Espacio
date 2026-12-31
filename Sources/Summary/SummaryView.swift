import SwiftUI

struct SummaryView: View {
    @Environment(PhotoLibrary.self) private var library
    @Environment(\.scenePhase) private var scenePhase
    @State private var storage = DeviceStorage.read()

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: Metrics.sectionSpacing) {
                    StorageSection(storage: storage)
                    LibrarySection()
                }
                .frame(maxWidth: Metrics.readableWidth, alignment: .leading)
                .padding(Metrics.screenPadding)
                .frame(maxWidth: .infinity)
            }
            .navigationTitle("Espacio")
            .toolbar {
                Button("Actualizar", systemImage: "arrow.clockwise", action: refresh)
            }
        }
        .task(id: scenePhase) {
            if scenePhase == .active { await reload() }
        }
    }

    private func refresh() {
        Task { await reload() }
    }

    private func reload() async {
        storage = DeviceStorage.read()
        await library.refresh()
    }
}

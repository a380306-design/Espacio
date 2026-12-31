import SwiftUI

struct SummaryView: View {
    @Environment(PhotoLibrary.self) private var library
    @Environment(\.scenePhase) private var scenePhase
    @State private var storage: DeviceStorage?
    @State private var didFail = false

    var body: some View {
        NavigationStack {
            // Solo hay desplazamiento cuando no cabe: iPhone horizontal, ventanas chicas o texto muy grande.
            ViewThatFits(in: .vertical) {
                SummaryContent(storage: storage, didFail: didFail)
                ScrollView {
                    SummaryContent(storage: storage, didFail: didFail)
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background {
                LevelBackground(level: storage?.usedFraction ?? 0)
            }
            .safeAreaBar(edge: .bottom) {
                if let issue = library.accessIssue {
                    AccessButton(issue: issue)
                }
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
        storage = await DeviceStorage.read()
        didFail = storage == nil
        await library.refresh()
    }
}

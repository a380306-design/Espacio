import SwiftUI

struct LibraryCounts: View {
    let summary: LibrarySummary?

    private let columns = [GridItem(.adaptive(minimum: 150), spacing: Metrics.itemSpacing)]

    var body: some View {
        VStack(alignment: .leading, spacing: Metrics.itemSpacing) {
            Text("Tu fototeca")
                .font(.title2)
                .bold()
            if let summary {
                LazyVGrid(columns: columns, spacing: Metrics.itemSpacing) {
                    CountTile(title: "Fotos", count: summary.photos, systemImage: "photo")
                    CountTile(title: "Videos", count: summary.videos, systemImage: "video")
                    CountTile(title: "Capturas", count: summary.screenshots, systemImage: "camera.viewfinder")
                    CountTile(title: "Live Photos", count: summary.livePhotos, systemImage: "livephoto")
                }
                Text("Fotos incluye también las capturas y las Live Photos.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            } else {
                ProgressView("Contando…")
            }
        }
    }
}

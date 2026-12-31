import SwiftUI

struct LibraryCounts: View {
    let summary: LibrarySummary?

    @Environment(\.horizontalSizeClass) private var horizontalSizeClass
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize

    var body: some View {
        VStack(alignment: .leading, spacing: Metrics.itemSpacing) {
            Text("Tu fototeca")
                .font(.title2)
                .bold()
                .accessibilityAddTraits(.isHeader)
            if let summary {
                LazyVGrid(columns: columns, spacing: Metrics.itemSpacing) {
                    CountTile(title: "Fotos", count: summary.photos, systemImage: "photo")
                    CountTile(title: "Videos", count: summary.videos, systemImage: "video")
                    CountTile(title: "Capturas", count: summary.screenshots, systemImage: "camera.viewfinder")
                    CountTile(title: "Live Photos", count: summary.livePhotos, systemImage: "livephoto")
                }
                Text("Fotos incluye también las capturas y las Live Photos.")
                    .font(.footnote)
            } else {
                ProgressView("Contando…")
            }
        }
    }

    /// Las cuatro en una fila si hay ancho; con texto muy grande, la mitad de columnas.
    private var columns: [GridItem] {
        let base = horizontalSizeClass == .regular ? 4 : 2
        let count = dynamicTypeSize.isAccessibilitySize ? base / 2 : base
        return Array(repeating: GridItem(.flexible(), spacing: Metrics.itemSpacing), count: count)
    }
}

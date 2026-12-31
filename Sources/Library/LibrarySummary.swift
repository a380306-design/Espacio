import Foundation
import Photos

/// Cuántos elementos hay en la fototeca. Solo cuenta: no descarga nada de iCloud.
nonisolated struct LibrarySummary: Equatable, Sendable {
    let photos: Int
    let videos: Int
    let screenshots: Int
    let livePhotos: Int

    /// Corre fuera del hilo principal para no trabar la pantalla.
    @concurrent
    static func load() async -> LibrarySummary {
        LibrarySummary(
            photos: count(.image),
            videos: count(.video),
            screenshots: count(.image, subtype: .photoScreenshot),
            livePhotos: count(.image, subtype: .photoLive)
        )
    }

    private static func count(_ type: PHAssetMediaType, subtype: PHAssetMediaSubtype? = nil) -> Int {
        let options = PHFetchOptions()
        if let subtype {
            options.predicate = NSPredicate(format: "(mediaSubtypes & %d) != 0", subtype.rawValue)
        }
        return PHAsset.fetchAssets(with: type, options: options).count
    }
}

import Observation
import Photos

/// Permiso y resumen de la fototeca que leen las pantallas.
@Observable
final class PhotoLibrary {
    private(set) var status = PHPhotoLibrary.authorizationStatus(for: .readWrite)
    private(set) var summary: LibrarySummary?

    func requestAccess() async {
        status = await PHPhotoLibrary.requestAuthorization(for: .readWrite)
        await refresh()
    }

    func refresh() async {
        if Demo.isActive {
            status = .authorized
            summary = Demo.summary
            return
        }
        status = PHPhotoLibrary.authorizationStatus(for: .readWrite)
        guard status == .authorized || status == .limited else {
            summary = nil
            return
        }
        summary = await LibrarySummary.load()
    }
}

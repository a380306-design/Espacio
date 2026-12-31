import Observation
import Photos

/// Permiso y resumen de la fototeca que leen las pantallas.
@Observable
final class PhotoLibrary {
    private(set) var status = Demo.scene?.status ?? PHPhotoLibrary.authorizationStatus(for: .readWrite)
    private(set) var summary = Demo.scene?.summary

    /// `nil` cuando hay acceso total.
    var accessIssue: AccessIssue? { AccessIssue(status) }

    func requestAccess() async {
        status = await PHPhotoLibrary.requestAuthorization(for: .readWrite)
        await refresh()
    }

    func refresh() async {
        guard Demo.scene == nil else { return }
        status = PHPhotoLibrary.authorizationStatus(for: .readWrite)
        guard status == .authorized || status == .limited else {
            summary = nil
            return
        }
        summary = await LibrarySummary.load()
    }
}

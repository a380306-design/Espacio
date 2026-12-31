import Photos

/// Casos que se revisan en las capturas automáticas. Se elige con `-demo full`, `-demo roomy`, etc.
nonisolated enum DemoScene: String {
    /// Equipo casi lleno, con acceso a Fotos.
    case full
    /// Equipo con espacio de sobra: el texto queda por encima del nivel.
    case roomy
    /// Primera vez: todavía no se ha pedido acceso a Fotos.
    case permission

    var storage: DeviceStorage {
        switch self {
        case .full: DeviceStorage(total: 63_990_000_000, free: 9_200_000_000)
        case .roomy, .permission: DeviceStorage(total: 255_870_000_000, free: 160_430_000_000)
        }
    }

    var status: PHAuthorizationStatus {
        self == .permission ? .notDetermined : .authorized
    }

    var summary: LibrarySummary? {
        self == .permission
            ? nil
            : LibrarySummary(photos: 18_240, videos: 1_630, screenshots: 2_115, livePhotos: 5_408)
    }
}

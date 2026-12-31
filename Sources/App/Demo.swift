import Foundation

/// Datos ficticios para las capturas automáticas (argumento `-demo`).
/// La app instalada nunca los usa.
nonisolated enum Demo {
    static let isActive = ProcessInfo.processInfo.arguments.contains("-demo")
    static let storage = DeviceStorage(total: 64_000_000_000, free: 9_200_000_000)
    static let summary = LibrarySummary(photos: 18_240, videos: 1_630, screenshots: 2_115, livePhotos: 5_408)
}

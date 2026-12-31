import Foundation

/// Espacio total y libre del equipo.
/// "Libre" incluye lo que iOS puede purgar solo, así que puede diferir un poco de Configuración.
nonisolated struct DeviceStorage: Equatable, Sendable {
    let total: Int64
    let free: Int64

    var used: Int64 { max(total - free, 0) }
    var usedFraction: Double { total > 0 ? Double(used) / Double(total) : 0 }

    static func read() -> DeviceStorage? {
        if Demo.isActive { return Demo.storage }
        let keys: Set<URLResourceKey> = [.volumeTotalCapacityKey, .volumeAvailableCapacityForImportantUsageKey]
        guard
            let values = try? URL.homeDirectory.resourceValues(forKeys: keys),
            let total = values.volumeTotalCapacity,
            let free = values.volumeAvailableCapacityForImportantUsage
        else { return nil }
        return DeviceStorage(total: Int64(total), free: free)
    }
}

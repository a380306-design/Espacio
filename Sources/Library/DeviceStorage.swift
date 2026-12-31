import Foundation

/// Espacio total y libre del equipo.
/// "Libre" incluye lo que iOS puede purgar solo, así que puede diferir un poco de Configuración.
nonisolated struct DeviceStorage: Equatable, Sendable {
    let total: Int64
    let free: Int64

    var used: Int64 { min(max(total - free, 0), max(total, 0)) }
    var usedFraction: Double { total > 0 ? Double(used) / Double(total) : 0 }

    /// Capacidad como la anuncia Apple. iOS reporta 63.99 GB en un equipo de 64 GB.
    var capacity: Int64 {
        let gigabyte = 1_000_000_000.0
        return Int64((Double(total) / gigabyte).rounded() * gigabyte)
    }

    /// Corre fuera del hilo principal: iOS tiene que calcular lo purgable y puede tardar.
    @concurrent
    static func read() async -> DeviceStorage? {
        if let scene = Demo.scene { return scene.storage }
        let keys: Set<URLResourceKey> = [.volumeTotalCapacityKey, .volumeAvailableCapacityForImportantUsageKey]
        guard
            let values = try? URL.homeDirectory.resourceValues(forKeys: keys),
            let total = values.volumeTotalCapacity,
            let free = values.volumeAvailableCapacityForImportantUsage
        else { return nil }
        return DeviceStorage(total: Int64(total), free: free)
    }
}

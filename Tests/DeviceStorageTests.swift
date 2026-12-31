import Testing
@testable import Espacio

@Suite("Almacenamiento del equipo")
struct DeviceStorageTests {
    @Test("Lo usado es lo que no está libre")
    func used() {
        let storage = DeviceStorage(total: 64_000, free: 9_200)
        #expect(storage.used == 54_800)
        #expect(storage.usedFraction == 54_800.0 / 64_000)
    }

    @Test("La parte usada nunca se sale de 0 a 1", arguments: [
        DeviceStorage(total: 100, free: 0),
        DeviceStorage(total: 100, free: 100),
        DeviceStorage(total: 100, free: 150),
        DeviceStorage(total: 100, free: -50),
        DeviceStorage(total: 0, free: 0),
        DeviceStorage(total: 0, free: 50),
    ])
    func fractionStaysInRange(storage: DeviceStorage) {
        #expect((0...1).contains(storage.usedFraction))
    }

    @Test("La capacidad se muestra como la anuncia Apple", arguments: [
        (63_989_493_760, 64_000_000_000),
        (127_989_493_760, 128_000_000_000),
        (511_866_826_752, 512_000_000_000),
        (1_000_000_000_000, 1_000_000_000_000),
    ] as [(Int64, Int64)])
    func capacity(total: Int64, expected: Int64) {
        #expect(DeviceStorage(total: total, free: 0).capacity == expected)
    }
}

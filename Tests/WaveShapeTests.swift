import SwiftUI
import Testing
@testable import Espacio

@Suite("El nivel")
struct WaveShapeTests {
    @Test("La onda cubre todo el ancho y no se sale por arriba", arguments: [402.0, 820.0, 1180.0])
    func coversItsFrame(width: Double) {
        let rect = CGRect(x: 0, y: 0, width: width, height: 600)
        // SwiftUI redondea las orillas del trazo a unas cienmilésimas de punto.
        let tolerance = 0.01
        for phase in stride(from: 0, to: 2 * CGFloat.pi, by: 0.5) {
            let bounds = WaveShape(length: Metrics.waveLength, phase: phase).path(in: rect).boundingRect
            #expect(bounds.minX <= rect.minX + tolerance)
            #expect(bounds.maxX >= rect.maxX - tolerance)
            #expect(bounds.minY >= rect.minY - tolerance)
            #expect(abs(bounds.maxY - rect.maxY) < tolerance)
        }
    }
}

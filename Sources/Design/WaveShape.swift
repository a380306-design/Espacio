import SwiftUI

/// Líquido que llena su marco. La superficie ondula entre la orilla de arriba y dos amplitudes más abajo.
nonisolated struct WaveShape: Shape {
    let length: CGFloat
    /// Avance de la onda, en radianes.
    let phase: CGFloat

    func path(in rect: CGRect) -> Path {
        // Un paso de más: sin él, la orilla derecha queda cortada en diagonal.
        let end = rect.maxX + Metrics.waveStep
        var path = Path()
        path.move(to: CGPoint(x: rect.minX, y: rect.maxY))
        for x in stride(from: rect.minX, through: end, by: Metrics.waveStep) {
            let height = 1 + sin(x / length * 2 * .pi + phase)
            path.addLine(to: CGPoint(x: x, y: rect.minY + Metrics.waveAmplitude * height))
        }
        path.addLine(to: CGPoint(x: end, y: rect.maxY))
        path.closeSubpath()
        return path
    }
}

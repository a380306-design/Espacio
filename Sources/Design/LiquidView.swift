import SwiftUI

/// El líquido: dos ondas lentas que se cruzan. Con Reducir movimiento se queda quieto.
struct LiquidView: View {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Environment(\.colorScheme) private var colorScheme

    var body: some View {
        TimelineView(.animation(minimumInterval: 1 / 30, paused: reduceMotion)) { timeline in
            let time = timeline.date.timeIntervalSinceReferenceDate
            ZStack {
                WaveShape(length: Metrics.waveLength * 1.4, phase: -phase(at: time, period: 24))
                    .fill(Color.accentColor.opacity(colorScheme == .dark ? 0.22 : 0.14))
                    .offset(y: -Metrics.waveAmplitude)
                WaveShape(length: Metrics.waveLength, phase: phase(at: time, period: 16))
                    .fill(.linearGradient(colors: depth, startPoint: .top, endPoint: .bottom))
            }
        }
    }

    /// Encima va texto en color primario: en claro el líquido se oscurece hacia el fondo
    /// y en oscuro se apaga, para que el contraste alcance en toda la altura.
    private var depth: [Color] {
        let opacities = colorScheme == .dark ? [0.5, 0.16] : [0.2, 0.46]
        return opacities.map { Color.accentColor.opacity($0) }
    }

    /// Vueltas completas cada `period` segundos.
    private func phase(at time: TimeInterval, period: TimeInterval) -> CGFloat {
        (time / period).truncatingRemainder(dividingBy: 1) * 2 * .pi
    }
}

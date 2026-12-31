import SwiftUI

/// "El nivel": el almacenamiento como líquido dentro del equipo. Su altura es el espacio usado.
struct LevelBackground: View {
    /// Parte usada del almacenamiento, de 0 a 1.
    let level: Double

    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        GeometryReader { proxy in
            LiquidView()
                .offset(y: proxy.size.height * (1 - level) - Metrics.waveAmplitude)
                .animation(reduceMotion ? nil : .smooth(duration: 1.6), value: level)
        }
        .ignoresSafeArea()
        .accessibilityHidden(true)
    }
}

import SwiftUI

/// Medidas de la app. Las pantallas no llevan números sueltos.
nonisolated enum Metrics {
    static let tightSpacing: CGFloat = 8
    static let itemSpacing: CGFloat = 12
    static let sectionSpacing: CGFloat = 32
    static let cardPadding: CGFloat = 16
    static let cardRadius: CGFloat = 24
    static let iconHeight: CGFloat = 24
    static let readableWidth: CGFloat = 640
    static let actionWidth: CGFloat = 400

    /// El margen que iOS le da al título grande: así el contenido queda alineado con él.
    static func screenMargin(for width: UserInterfaceSizeClass?) -> CGFloat {
        width == .regular ? 20 : 16
    }

    // El nivel
    static let waveAmplitude: CGFloat = 8
    static let waveLength: CGFloat = 480
    static let waveStep: CGFloat = 8
}

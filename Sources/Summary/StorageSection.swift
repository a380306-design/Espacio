import SwiftUI

struct StorageSection: View {
    let storage: DeviceStorage?
    let didFail: Bool

    @Environment(\.horizontalSizeClass) private var horizontalSizeClass
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize

    var body: some View {
        if let storage {
            VStack(alignment: .leading, spacing: Metrics.tightSpacing) {
                VStack(alignment: .leading, spacing: 0) {
                    Text(storage.free, format: .byteCount(style: .file))
                        .font(.system(.largeTitle, design: .rounded, weight: .bold).scaled(by: numberScale))
                        .monospacedDigit()
                        .lineLimit(1)
                        .minimumScaleFactor(0.5)
                    Text("libres")
                        .font(.title2)
                        .bold()
                }
                Text("\(storage.used, format: .byteCount(style: .file)) usados de \(storage.capacity, format: .byteCount(style: .file))")
            }
            .accessibilityElement(children: .combine)
        } else if didFail {
            Text("No se pudo leer el almacenamiento. Toca Actualizar para intentarlo otra vez.")
        }
    }

    /// Con texto muy grande el estilo ya creció solo: multiplicarlo cortaría la cifra en iPhone.
    private var numberScale: Double {
        if dynamicTypeSize.isAccessibilitySize { return 1 }
        return horizontalSizeClass == .regular ? 3 : 2
    }
}

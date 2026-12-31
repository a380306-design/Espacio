import SwiftUI

struct StorageSection: View {
    let storage: DeviceStorage?

    var body: some View {
        if let storage {
            VStack(alignment: .leading, spacing: Metrics.itemSpacing) {
                Text("\(storage.free, format: .byteCount(style: .file)) libres")
                    .font(.system(.largeTitle, design: .rounded, weight: .bold))
                    .monospacedDigit()
                ProgressView(value: storage.usedFraction)
                    .accessibilityLabel("Almacenamiento usado")
                Text("\(storage.used, format: .byteCount(style: .file)) usados de \(storage.total, format: .byteCount(style: .file))")
                    .foregroundStyle(.secondary)
            }
        } else {
            Text("No se pudo leer el almacenamiento. Toca Actualizar para intentarlo otra vez.")
        }
    }
}

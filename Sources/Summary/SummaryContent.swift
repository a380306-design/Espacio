import SwiftUI

/// Lo que se lee en Resumen: el espacio libre arriba y la fototeca abajo, con el líquido en medio.
struct SummaryContent: View {
    let storage: DeviceStorage?
    let didFail: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            StorageSection(storage: storage, didFail: didFail)
            Spacer(minLength: Metrics.sectionSpacing)
            LibrarySection()
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        // El margen del sistema: es el mismo del título y cambia entre iPhone y iPad.
        .scenePadding(.horizontal)
        .padding(.top, Metrics.itemSpacing)
        .padding(.bottom, Metrics.screenPadding)
    }
}

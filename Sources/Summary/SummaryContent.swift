import SwiftUI

/// Lo que se lee en Resumen: el espacio libre arriba y la fototeca abajo, con el líquido en medio.
struct SummaryContent: View {
    let storage: DeviceStorage?
    let didFail: Bool

    @Environment(\.horizontalSizeClass) private var horizontalSizeClass

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            StorageSection(storage: storage, didFail: didFail)
            Spacer(minLength: Metrics.sectionSpacing)
            LibrarySection()
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, Metrics.screenMargin(for: horizontalSizeClass))
        .padding(.top, Metrics.itemSpacing)
        .padding(.bottom, Metrics.cardPadding)
    }
}

import SwiftUI

struct CountTile: View {
    let title: LocalizedStringResource
    let count: Int
    let systemImage: String

    var body: some View {
        VStack(alignment: .leading, spacing: Metrics.tightSpacing) {
            Image(systemName: systemImage)
                .foregroundStyle(.tint)
                .accessibilityHidden(true)
            Text(count, format: .number)
                .font(.system(.title, design: .rounded, weight: .bold))
                .monospacedDigit()
            Text(title)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(Metrics.cardPadding)
        // Fondo opaco: el texto secundario perdería contraste directamente sobre el líquido.
        .background(.background.secondary, in: .rect(cornerRadius: Metrics.cardRadius))
        .accessibilityElement(children: .combine)
    }
}

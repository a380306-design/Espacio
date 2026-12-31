import SwiftUI

struct AccessPrompt: View {
    let title: LocalizedStringKey
    let message: LocalizedStringKey
    let button: LocalizedStringKey
    let action: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: Metrics.itemSpacing) {
            Text(title)
                .font(.title2)
                .bold()
            Text(message)
                .foregroundStyle(.secondary)
            Button(button, action: action)
                .buttonStyle(.glassProminent)
                .controlSize(.large)
        }
    }
}

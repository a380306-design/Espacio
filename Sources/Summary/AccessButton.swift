import SwiftUI

/// Acción principal de Resumen mientras falte acceso a Fotos. Flota abajo, sobre el líquido.
struct AccessButton: View {
    let issue: AccessIssue

    @Environment(PhotoLibrary.self) private var library
    @Environment(\.openURL) private var openURL

    var body: some View {
        Button(action: resolve) {
            Text(issue.action)
                // En oscuro el color de acento es claro y el texto blanco no se leería.
                .foregroundStyle(.background)
                .frame(maxWidth: .infinity)
        }
        .buttonStyle(.glassProminent)
        .controlSize(.large)
        .frame(maxWidth: Metrics.actionWidth)
        .padding(.horizontal, Metrics.screenPadding)
    }

    private func resolve() {
        switch issue {
        case .notAsked:
            Task { await library.requestAccess() }
        case .denied, .limited:
            if let url = URL(string: UIApplication.openSettingsURLString) {
                openURL(url)
            }
        }
    }
}

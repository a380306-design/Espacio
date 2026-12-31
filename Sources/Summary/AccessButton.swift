import SwiftUI

/// Acción principal de Resumen mientras falte acceso a Fotos. Flota abajo, sobre el líquido.
struct AccessButton: View {
    let issue: AccessIssue

    @Environment(PhotoLibrary.self) private var library
    @Environment(\.colorScheme) private var colorScheme
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass
    @Environment(\.openURL) private var openURL

    var body: some View {
        Button(action: resolve) {
            Text(issue.action)
                .font(.headline)
                // En oscuro el color de acento es claro y el texto blanco no se leería.
                // `.background` no sirve aquí: dentro del vidrio toma el color del botón.
                .foregroundStyle(colorScheme == .dark ? .black : .white)
                .frame(maxWidth: .infinity)
        }
        .buttonStyle(.glassProminent)
        .controlSize(.large)
        // Más grande que esto taparía el mensaje; con el dedo encima, iOS lo muestra ampliado.
        .dynamicTypeSize(...DynamicTypeSize.accessibility1)
        .accessibilityShowsLargeContentViewer()
        .frame(maxWidth: Metrics.actionWidth)
        // En iPad queda alineado con el mensaje, no suelto en el centro.
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, Metrics.screenMargin(for: horizontalSizeClass))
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

import Photos
import SwiftUI
import UIKit

struct LibrarySection: View {
    @Environment(PhotoLibrary.self) private var library
    @Environment(\.openURL) private var openURL

    var body: some View {
        switch library.status {
        case .notDetermined:
            AccessPrompt(
                title: "Revisa tu fototeca",
                message: "La app necesita ver tus fotos y videos para contarlos. Todo se queda en este equipo.",
                button: "Permitir acceso a Fotos",
                action: requestAccess
            )
        case .denied, .restricted:
            AccessPrompt(
                title: "Sin acceso a Fotos",
                message: "Actívalo en Configuración: toca Fotos y elige Acceso total.",
                button: "Abrir Configuración",
                action: openSettings
            )
        default:
            LibraryCounts(summary: library.summary)
            if library.status == .limited {
                AccessPrompt(
                    title: "Acceso limitado",
                    message: "Solo diste acceso a algunas fotos, así que estos números están incompletos.",
                    button: "Cambiar en Configuración",
                    action: openSettings
                )
            }
        }
    }

    private func requestAccess() {
        Task { await library.requestAccess() }
    }

    private func openSettings() {
        if let url = URL(string: UIApplication.openSettingsURLString) {
            openURL(url)
        }
    }
}

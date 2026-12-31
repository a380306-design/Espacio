import Foundation
import Photos

/// Lo que falta para poder contar la fototeca completa. No hay caso para el acceso total: ahí no falta nada.
nonisolated enum AccessIssue: Sendable {
    case notAsked
    case denied
    case limited

    init?(_ status: PHAuthorizationStatus) {
        switch status {
        case .authorized: return nil
        case .limited: self = .limited
        case .notDetermined: self = .notAsked
        case .denied, .restricted: self = .denied
        @unknown default: self = .denied
        }
    }

    var title: LocalizedStringResource {
        switch self {
        case .notAsked: "Revisa tu fototeca"
        case .denied: "Sin acceso a Fotos"
        case .limited: "Acceso limitado"
        }
    }

    var message: LocalizedStringResource {
        switch self {
        case .notAsked: "La app necesita ver tus fotos y videos para contarlos. Todo se queda en este equipo."
        case .denied: "Actívalo en Configuración: toca Fotos y elige Acceso total."
        case .limited: "Solo diste acceso a algunas fotos, así que estos números están incompletos."
        }
    }

    var action: LocalizedStringResource {
        switch self {
        case .notAsked: "Permitir acceso a Fotos"
        case .denied: "Abrir Configuración"
        case .limited: "Cambiar en Configuración"
        }
    }
}

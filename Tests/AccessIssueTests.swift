import Photos
import Testing
@testable import Espacio

@Suite("Permiso de Fotos")
struct AccessIssueTests {
    @Test("Con acceso total no falta nada")
    func fullAccess() {
        #expect(AccessIssue(.authorized) == nil)
    }

    @Test("Cada permiso incompleto tiene su aviso", arguments: [
        (.notDetermined, .notAsked),
        (.denied, .denied),
        (.restricted, .denied),
        (.limited, .limited),
    ] as [(PHAuthorizationStatus, AccessIssue)])
    func incompleteAccess(status: PHAuthorizationStatus, expected: AccessIssue) {
        #expect(AccessIssue(status) == expected)
    }
}

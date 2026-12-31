import Foundation

/// Datos ficticios para las capturas automáticas (argumento `-demo`).
/// La app instalada nunca los usa.
nonisolated enum Demo {
    /// `nil` cuando la app se abre normalmente.
    static let scene: DemoScene? = {
        let arguments = ProcessInfo.processInfo.arguments
        guard let index = arguments.firstIndex(of: "-demo") else { return nil }
        let name = arguments.dropFirst(index + 1).first ?? ""
        return DemoScene(rawValue: name) ?? .full
    }()
}

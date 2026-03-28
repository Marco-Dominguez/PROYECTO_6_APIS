import SwiftUI

enum ModoTema: String, CaseIterable {
    case claro = "Claro"
    case oscuro = "Oscuro"
    case sistema = "Sistema"
    
    var colorScheme: ColorScheme? {
        switch self {
        case .claro: return .light
        case .oscuro: return .dark
        case .sistema: return nil
        }
    }
}

enum TamañoTexto: String, CaseIterable {
    case pequeno = "Pequeño"
    case mediano = "Mediano"
    case grande = "Grande"
    
    var escala: DynamicTypeSize {
        switch self {
        case .pequeno: return .small
        case .mediano: return .medium
        case .grande: return .xxxLarge
        }
    }
}

@Observable
class ControladorConfiguracion {
    private let defaults = UserDefaults.standard
    
    // apariencia
    var modoTema: ModoTema {
        didSet { defaults.set(modoTema.rawValue, forKey: "modo_tema") }
    }
    
    var tamañoTexto: TamañoTexto {
        didSet { defaults.set(tamañoTexto.rawValue, forKey: "tamaño_texto") }
    }
    
    // descargas
    var tiempoEsperaMinimo: Int {
        didSet { defaults.set(tiempoEsperaMinimo, forKey: "tiempo_espera_minimo") }
    }
    
    var tiempoEsperaMaximo: Int {
        didSet { defaults.set(tiempoEsperaMaximo, forKey: "tiempo_espera_maximo") }
    }
    
    var versionApp: String {
        Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0"
    }
    
    var buildApp: String {
        Bundle.main.infoDictionary?["CFBundleVersion"] as? String ?? "1"
    }
    
    init() {
        let defaults = UserDefaults.standard
        self.modoTema = ModoTema(rawValue: defaults.string(forKey: "modo_tema") ?? "") ?? .oscuro
        self.tamañoTexto = TamañoTexto(rawValue: defaults.string(forKey: "tamaño_texto") ?? "") ?? .mediano
        self.tiempoEsperaMinimo = defaults.object(forKey: "tiempo_espera_minimo") as? Int ?? 1
        self.tiempoEsperaMaximo = defaults.object(forKey: "tiempo_espera_maximo") as? Int ?? 3
    }
}

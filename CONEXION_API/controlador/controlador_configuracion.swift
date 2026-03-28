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
    // apariencia
    var modoTema: ModoTema {
        get { ModoTema(rawValue: temaGuardado) ?? .oscuro }
        set { temaGuardado = newValue.rawValue }
    }
    
    var tamañoTexto: TamañoTexto {
        get { TamañoTexto(rawValue: tamañoGuardado) ?? .mediano }
        set { tamañoGuardado = newValue.rawValue }
    }
    
    // descargas
    var tiempoEsperaMinimo: Int {
        get { minimoGuardado }
        set { minimoGuardado = newValue }
    }
    
    var tiempoEsperaMaximo: Int {
        get { maximoGuardado }
        set { maximoGuardado = newValue }
    }
    
    @ObservationIgnored @AppStorage("modo_tema") private var temaGuardado: String = ModoTema.oscuro.rawValue
    @ObservationIgnored @AppStorage("tamaño_texto") private var tamañoGuardado: String = TamañoTexto.mediano.rawValue
    @ObservationIgnored @AppStorage("tiempo_espera_minimo") private var minimoGuardado: Int = 1
    @ObservationIgnored @AppStorage("tiempo_espera_maximo") private var maximoGuardado: Int = 3
    
    var versionApp: String {
        Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0"
    }
    
    var buildApp: String {
        Bundle.main.infoDictionary?["CFBundleVersion"] as? String ?? "1"
    }
}

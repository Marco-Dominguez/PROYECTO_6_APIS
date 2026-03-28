import Foundation

enum TamañoAvatar {
    case pequeno
    case grande
    
    var tamañoImagen: CGFloat {
        switch self {
        case .pequeno: return 40
        case .grande: return 60
        }
    }
    
    var tamañoIcono: CGFloat {
        switch self {
        case .pequeno: return 14
        case .grande: return 18
        }
    }
    
    var tamañoFondoIcono: CGFloat {
        switch self {
        case .pequeno: return 16
        case .grande: return 20
        }
    }
}

import SwiftUI

enum EstadosBasicos{
    case descargando
    case error_en_la_descarga
    case esperando
}

@Observable
class ControladorUsuario{
    var estado: EstadosBasicos = .esperando
    var usuario: Usuario? = nil
    
    func descargar_usuario(id: Int){
        if estado != .esperando { return }
        
        estado = .descargando
        
        Task{
            try await esperar_descarga()
            
            if let usuario_descargado: Usuario = await descargar(ruta: "users/\(id)") {
                usuario = usuario_descargado
                estado = .esperando
            } else {
                estado = .error_en_la_descarga
            }
        }
    }
}


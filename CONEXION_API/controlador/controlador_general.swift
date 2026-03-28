import SwiftUI

@Observable
class ControladorGeneral{
    public var estado: EstadosControladorGeneral = .en_espera
    public var publicaciones: [Publicacion] = []
    public var publicacion: Publicacion? = nil
    
    private func ejecutar_descarga(estado_carga: EstadosControladorGeneral, accion: @escaping () async -> Void) {
        if estado != .en_espera { return }
        
        estado = estado_carga
        
        Task {
            try await esperar_descarga()
            await accion()
            estado = .en_espera
        }
    }
    
    func descargar_publicacion(id: Int) {
        self.publicacion = nil
        
        ejecutar_descarga(estado_carga: .descargando_publicacion) {
            await self._descargar_publicacion(id: String(id))
            await self._descargar_comentarios_de_publicacion(id: String(id))
            await self._descargar_usuario(id: self.publicacion?.userId ?? -1)
        }
    }
    
    func descargar_usuario(id: Int) {
        ejecutar_descarga(estado_carga: .descargando_publicacion) {
            await self._descargar_usuario(id: id)
        }
    }
    
    func descargar_publicaciones() {
        ejecutar_descarga(estado_carga: .descargando_publicaciones) {
            await self._descargar_publicaciones()
        }
    }
    
    private func _descargar_publicacion(id: String) async {
        if let publicacion: Publicacion = await descargar(ruta: "posts/\(id)") {
            self.publicacion = publicacion
        } else {
            estado = .error_en_descarga
        }
    }
    
    private func _descargar_comentarios_de_publicacion(id: String) async {
        if let comentarios: [Comentario] = await descargar(ruta: "posts/\(id)/comments") {
            self.publicacion?.comentarios = comentarios
        } else {
            estado = .error_en_descarga
        }
    }
    
    private func _descargar_usuario(id: Int) async {
        if let usuario: Usuario = await descargar(ruta: "users/\(id)") {
            self.publicacion?.usuario = usuario
        } else {
            estado = .error_en_descarga
        }
    }
    
    private func _descargar_publicaciones() async {
        if let respuesta: [Publicacion] = await descargar(ruta: "posts") {
            publicaciones = respuesta
        } else {
            estado = .error_en_descarga
        }
    }
}


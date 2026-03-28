struct Publicacion: Identifiable, Codable {
    let userId: Int
    let id: Int
    let title: String
    let body: String
    
    var comentarios: [Comentario]?
    var usuario: Usuario?
}

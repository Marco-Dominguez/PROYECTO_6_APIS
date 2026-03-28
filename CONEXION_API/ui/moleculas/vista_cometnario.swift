import SwiftUI

struct VistaComentario: View {
    var comentario: Comentario
    
    var body: some View {
        Text("Cuerpo: \(comentario.body)")
        Text("De: \(comentario.name)")
    }
}

import SwiftUI

struct MiniVistaUsuario: View {
    var usuario: Usuario
    
    var body: some View {
        Text("Nombre: \(usuario.name)")
    }
}

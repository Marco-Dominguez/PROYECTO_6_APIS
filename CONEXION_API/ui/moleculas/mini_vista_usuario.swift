import SwiftUI

struct MiniVistaUsuario: View {
    var usuario: Usuario
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HeaderUsuario()
            
            NombreUsuario(name: usuario.name, username: usuario.username)
            
            // catchphrase de la compañia
            Text(usuario.company.catchPhrase)
                .font(.subheadline)
                .foregroundStyle(.primary)
            
            // website
            Text(usuario.website)
                .font(.subheadline)
                .foregroundStyle(.blue)
            
            // email
            Text("Business: \(usuario.email)")
                .font(.subheadline)
                .foregroundStyle(.primary)
            
            ContadoresUsuario()
            
            CompaniaUsuario(nombreCompania: usuario.company.name)
            
            BotonResumenPerfil()
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color(.systemGray6).opacity(0.15))
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(.gray.opacity(0.3), lineWidth: 1)
                )
        )
    }
}

#Preview {
    let usuarioEjemplo = Usuario(
        id: 1,
        name: "Juan Perez",
        username: "juanperez",
        email: "juan@correo.com",
        phone: "555-1234",
        website: "juanperez.com",
        company: Compañia(
            name: "Empresa Ejemplo",
            catchPhrase: "Innovacion sin limites",
            bs: "soluciones tecnologicas"
        )
    )
    
    MiniVistaUsuario(usuario: usuarioEjemplo)
        .background(.black)
        .preferredColorScheme(.dark)
}


import SwiftUI

struct VistaComentario: View {
    var comentario: Comentario
    
    @State private var meGusta: Bool = false
    
    var body: some View {
        HStack(alignment: .top, spacing: 10) {
            // avatar
            AvatarPublicacion()
            
            VStack(alignment: .leading, spacing: 6) {
                // nombre, email y opciones
                HStack {
                    HStack(spacing: 4) {
                        Text(comentario.name)
                            .font(.subheadline)
                            .fontWeight(.bold)
                            .foregroundStyle(.primary)
                            .lineLimit(1)
                        
                        Text("@\(comentario.email)")
                            .font(.caption)
                            .foregroundStyle(.gray)
                            .lineLimit(1)
                    }
                    
                    Spacer()
                    
                    Image(systemName: "ellipsis")
                        .foregroundStyle(.gray)
                        .font(.caption)
                }
                
                // cuerpo
                Text(comentario.body)
                    .font(.subheadline)
                    .foregroundStyle(.primary)
                    .multilineTextAlignment(.leading)
                
                // acciones
                AccionesPublicacion(cantidadComentarios: 0)
            }
        }
        .padding(.vertical, 8)
    }
}

#Preview {
    let comentarioEjemplo = Comentario(
        postId: 1,
        id: 1,
        name: "Comentario de ejemplo",
        email: "ejemplo@correo.com",
        body: "Este es un comentario de prueba para el preview."
    )
    
    VistaComentario(comentario: comentarioEjemplo)
        .background(.black)
        .preferredColorScheme(.dark)
}

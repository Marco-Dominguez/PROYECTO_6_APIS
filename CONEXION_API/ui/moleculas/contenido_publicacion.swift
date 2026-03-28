import SwiftUI

struct VistaContenidoPublicacion: View {
    var publicacion: Publicacion
    
    var body: some View {
        // avatar, username, tiempo y opciones
        HStack(alignment: .top){
            if let usuario = publicacion.usuario{
                NavigationLink{
                    PantallaUsuario(id: usuario.id)
                } label: {
                    HStack(spacing: 10){
                        AvatarPublicacion()
                        NombreTiempoPublicacion(username: usuario.username)
                    }
                }
                .buttonStyle(.plain)
            }
            
            Spacer()
            
            BotonOpciones()
        }
        
        // cuerpo
        Text(publicacion.body)
            .font(.subheadline)
            .foregroundStyle(.primary)
            .multilineTextAlignment(.leading)
        
        // acciones
        AccionesPublicacion(cantidadComentarios: publicacion.comentarios?.count ?? 0)
    }
}

#Preview {
    NavigationStack {
        PantallaPublicacion(id: 3)
            .environment(ControladorGeneral())
    }
    .preferredColorScheme(.dark)
}

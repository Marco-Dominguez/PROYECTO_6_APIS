import SwiftUI

struct VistaPublicacion: View{
    var publicacion: Publicacion
    
    var body: some View{
        VStack(alignment: .leading, spacing: 12){
            // avatar, username, tiempo y opciones
            HStack(alignment: .top){
                if let usuario = publicacion.usuario{
                    NavigationLink{
                        PantallaUsuario(id: usuario.id)
                    } label: {
                        HStack(spacing: 10){
                            AvatarPublicacion()
                            
                            // nombre y tiempo
                            HStack(spacing: 6){
                                Text(usuario.username)
                                    .font(.subheadline)
                                    .fontWeight(.bold)
                                    .foregroundStyle(.white)
                                
                                Text("20 h")
                                    .font(.subheadline)
                                    .foregroundStyle(.gray)
                            }
                        }
                    }
                }
                
                Spacer()
                
                Button{} label: {
                    Image(systemName: "ellipsis")
                        .foregroundStyle(.white)
                }
            }
            
            // cuerpo
            Text(publicacion.body)
                .font(.subheadline)
                .foregroundStyle(.white)
                .multilineTextAlignment(.leading)
            
            // acciones
            AccionesPublicacion(cantidadComentarios: publicacion.comentarios?.count ?? 0)
            
            Divider()
                .background(.gray.opacity(0.3))
            
            // comentarios
            if let comentarios = publicacion.comentarios, !comentarios.isEmpty {
                ForEach(comentarios){ comentario in
                    VistaComentario(comentario: comentario)
                }
            }
        }
        .padding(.horizontal)
        .padding(.vertical, 10)
        .background(.black)
    }
}

#Preview{
    NavigationStack{
        PantallaPublicacion(id: 3)
            .environment(ControladorGeneral())
    }
    .preferredColorScheme(.dark)
}

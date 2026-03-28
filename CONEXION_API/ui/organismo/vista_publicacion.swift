import SwiftUI

struct VistaPublicacion: View{
    var publicacion: Publicacion
    
    var body: some View{
        VStack(alignment: .leading, spacing: 12){
            // publicacion
            VistaContenidoPublicacion(publicacion: publicacion)
            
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

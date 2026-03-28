import SwiftUI


struct Inicio: View {
    @Environment(ControladorGeneral.self) var controlador
    
    var body: some View {
        NavigationStack{
            switch(controlador.estado){
                case .descargando_publicaciones:
                    Text("CArgando, por favor espera")
                    
                case .en_espera:
                    ScrollView{
                        LazyVStack(alignment: .leading, spacing: 0){
                            ForEach(controlador.publicaciones){ publicacion in
                                NavigationLink{
                                    PantallaPublicacion(id: publicacion.id)
                                } label: {
                                    HStack(spacing: 10){
                                        AvatarPublicacion()
                                        
                                        VStack(alignment: .leading, spacing: 4){
                                            NombreTiempoPublicacion(username: "user_\(publicacion.userId)")
                                            
                                            Text(publicacion.title)
                                                .font(.subheadline)
                                                .foregroundStyle(.white)
                                                .multilineTextAlignment(.leading)
                                                .lineLimit(2)
                                            
                                            AccionesPublicacion(cantidadComentarios: 0)
                                        }
                                        
                                        Spacer()
                                        
                                        BotonOpciones()
                                    }
                                    .padding(.horizontal)
                                    .padding(.vertical, 12)
                                }
                                
                                Divider()
                                    .background(.gray.opacity(0.3))
                            }
                        }
                    }
                    
                    
                case .descargando_publicacion:
                    Image(systemName: "arrowshape.down.circle")
                        .symbolEffect(.pulse)
                case .error_en_descarga:
                    Text("ERROR: Asegurate de tener wifi!!!")
            }
        }
        .background(.black)
        .preferredColorScheme(.dark)
        .onAppear{
            controlador.descargar_publicaciones()
        }
        
    }
}

#Preview {
    Inicio()
        .environment(ControladorGeneral())
        .preferredColorScheme(.dark)
}

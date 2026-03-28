import SwiftUI

struct PantallaUsuario: View {
    var id: Int
    
    @State var gestor_usuario = ControladorUsuario()
    
    var body: some View {
        VStack{
            switch(gestor_usuario.estado){
                case .descargando:
                    Image(systemName: "arrow.down.circle.fill")
                        .symbolEffect(.breathe)
                    
                case .error_en_la_descarga:
                    Text("Hay un problema en alguna parte")
                    
                case .esperando:
                    if let usuario = gestor_usuario.usuario{
                        MiniVistaUsuario(usuario: usuario)
                    }
                    else {
                        Text("Error 404")
                    }
            }
            
        }
        .background(.black)
        .preferredColorScheme(.dark)
        .onAppear{
            gestor_usuario.descargar_usuario(id: id)
        }
    }
}

#Preview {
    PantallaUsuario(id: 5)
        .preferredColorScheme(.dark)
}

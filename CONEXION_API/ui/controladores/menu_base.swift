import SwiftUI

struct MenuBase: View {
    @Environment(ControladorGeneral.self) var controlador
    
    var body: some View {
        TabView{
            Tab("Publiaciones", systemImage: "square.and.pencil"){
                Inicio()
            }
            .badge(controlador.publicaciones.count)
            
            
            Tab("Perfil", systemImage: "person.crop.circle.fill") {
                PantallaUsuario(id: 7)
            }
            
            
            Tab("Configuración", systemImage: "gearshape") {
                Text("Tambien una de configuracion")
            }
            .badge("!")
        }
    }
}

#Preview{
    MenuBase()
        .environment(ControladorGeneral())
}

import SwiftUI

struct PantallaConfiguracion: View {
    @Environment(ControladorConfiguracion.self) var config
    @Environment(ControladorGeneral.self) var controlador
    
    var body: some View {
        @Bindable var config = config
        
        NavigationStack {
            List {
                // apariencia
                Section("Apariencia") {
                    Picker("Tema", selection: $config.modoTema) {
                        ForEach(ModoTema.allCases, id: \.self) { modo in
                            Text(modo.rawValue).tag(modo)
                        }
                    }
                    
                    Picker("Tamaño de texto", selection: $config.tamañoTexto) {
                        ForEach(TamañoTexto.allCases, id: \.self) { tamaño in
                            Text(tamaño.rawValue).tag(tamaño)
                        }
                    }
                }
                
                // descargas
                Section("Descargas") {
                    VStack(alignment: .leading) {
                        Text("Espera minima: \(config.tiempoEsperaMinimo)s")
                        Slider(
                            value: Binding(
                                get: { Double(config.tiempoEsperaMinimo) },
                                set: { config.tiempoEsperaMinimo = Int($0) }
                            ),
                            in: 0...5,
                            step: 1
                        )
                    }
                    
                    VStack(alignment: .leading) {
                        Text("Espera maxima: \(config.tiempoEsperaMaximo)s")
                        Slider(
                            value: Binding(
                                get: { Double(config.tiempoEsperaMaximo) },
                                set: { config.tiempoEsperaMaximo = max(Int($0), config.tiempoEsperaMinimo) }
                            ),
                            in: 1...10,
                            step: 1
                        )
                    }
                    
                    Button(role: .destructive) {
                        controlador.publicaciones = []
                        controlador.publicacion = nil
                    } label: {
                        HStack {
                            Image(systemName: "trash")
                            Text("Limpiar cache")
                        }
                    }
                }
                
                // Cuenta
                Section("Cuenta") {
                    NavigationLink {
                        PantallaUsuario(id: 7)
                    } label: {
                        HStack {
                            Image(systemName: "person.circle.fill")
                                .resizable()
                                .frame(width: 40, height: 40)
                                .foregroundStyle(.gray)
                            
                            VStack(alignment: .leading) {
                                Text("Mi perfil")
                                    .fontWeight(.bold)
                                Text("Ver informacion de cuenta")
                                    .font(.caption)
                                    .foregroundStyle(.gray)
                            }
                        }
                    }
                    
                    Button(role: .destructive) {
                    } label: {
                        HStack {
                            Image(systemName: "rectangle.portrait.and.arrow.right")
                            Text("Cerrar sesion")
                        }
                    }
                }
                
                // info
                Section("Informacion") {
                    HStack {
                        Text("Version")
                        Spacer()
                        Text("\(config.versionApp) (\(config.buildApp))")
                            .foregroundStyle(.gray)
                    }
                    
                    Link(destination: URL(string: "https://jsonplaceholder.typicode.com")!) {
                        HStack {
                            Image(systemName: "link")
                            Text("JSONPlaceholder API")
                            Spacer()
                            Image(systemName: "arrow.up.right.square")
                                .foregroundStyle(.gray)
                        }
                    }
                    
                    HStack {
                        Text("Alumno")
                        Spacer()
                        Text("Marco Dominguez")
                            .foregroundStyle(.gray)
                    }
                    HStack {
                        Text("Materia")
                        Spacer()
                        Text("Desarrollo iOs")
                            .foregroundStyle(.gray)
                    }
                }
            }
            .navigationTitle("Configuracion")
        }
    }
}

#Preview {
    PantallaConfiguracion()
        .environment(ControladorConfiguracion())
        .environment(ControladorGeneral())
        .preferredColorScheme(.dark)
}

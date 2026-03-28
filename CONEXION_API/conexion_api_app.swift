//
//  CONEXION_APIApp.swift
//  CONEXION_API
//
//  Created by Marco Dominguez on 23/03/26.
//

import SwiftUI

@main
struct conexion_apiApp: App {
    @State var controlador_general = ControladorGeneral()
    @State var controlador_configuracion = ControladorConfiguracion()
    
    var body: some Scene {
        WindowGroup {
            MenuBase()
                .environment(controlador_general)
                .environment(controlador_configuracion)
                .preferredColorScheme(controlador_configuracion.modoTema.colorScheme)
                .dynamicTypeSize(controlador_configuracion.tamañoTexto.escala)
        }
    }
}

#Preview{
    MenuBase()
        .environment(ControladorGeneral())
        .environment(ControladorConfiguracion())
        .preferredColorScheme(.dark)
}


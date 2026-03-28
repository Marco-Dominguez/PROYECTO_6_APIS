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
    
    var body: some Scene {
        WindowGroup {
            MenuBase()
                .environment(controlador_general)
        }
    }
}

#Preview{
    MenuBase()
        .environment(ControladorGeneral())
}


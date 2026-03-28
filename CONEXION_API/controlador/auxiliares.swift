import Foundation

// espera entre las configuraciones
func esperar_descarga() async throws {
    let minimo = UserDefaults.standard.integer(forKey: "tiempo_espera_minimo")
    let maximo = UserDefaults.standard.integer(forKey: "tiempo_espera_maximo")
    
    let min = minimo > 0 ? minimo : 1
    let max = maximo > min ? maximo : min + 1
    
    let segundos = Int.random(in: min...max)
    try await Task.sleep(for: .seconds(segundos))
}

func construir_url(ruta: String) -> String {
    return "\(url_base)/\(ruta)"
}

func descargar<Tipo: Codable>(ruta: String) async -> Tipo? {
    let url = construir_url(ruta: ruta)
    return await ServicioAPI.descargar_informacion(desde: url)
}

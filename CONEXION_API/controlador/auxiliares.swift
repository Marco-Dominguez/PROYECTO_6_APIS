import Foundation

// espera entre 1 y 3 segundos
func esperar_descarga() async throws {
    let segundos = Int.random(in: 1...3)
    try await Task.sleep(for: .seconds(segundos))
}

func construir_url(ruta: String) -> String {
    return "\(url_base)/\(ruta)"
}

func descargar<Tipo: Codable>(ruta: String) async -> Tipo? {
    let url = construir_url(ruta: ruta)
    return await ServicioAPI.descargar_informacion(desde: url)
}


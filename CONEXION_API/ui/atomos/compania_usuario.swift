import SwiftUI

struct CompaniaUsuario: View {
    var nombreCompania: String
    
    var body: some View {
        HStack(spacing: 8) {
            Image(systemName: "building.2.fill")
                .foregroundStyle(.gray)
                .font(.caption)
            
            Text("\(nombreCompania) sigue a este usuario")
                .font(.caption)
                .foregroundStyle(.gray)
        }
    }
}

#Preview {
    CompaniaUsuario(nombreCompania: "Empresa Ejemplo")
        .background(.black)
        .preferredColorScheme(.dark)
}

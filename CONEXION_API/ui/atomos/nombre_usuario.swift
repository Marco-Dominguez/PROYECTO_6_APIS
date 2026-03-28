import SwiftUI

struct NombreUsuario: View {
    var name: String
    var username: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(name)
                .font(.title3)
                .fontWeight(.bold)
                .foregroundStyle(.primary)
            
            Text("@\(username)")
                .font(.subheadline)
                .foregroundStyle(.gray)
        }
    }
}

#Preview {
    NombreUsuario(name: "Juan Perez", username: "juanperez")
        .background(.black)
        .preferredColorScheme(.dark)
}

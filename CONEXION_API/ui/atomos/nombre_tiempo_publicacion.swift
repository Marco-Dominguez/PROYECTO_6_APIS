import SwiftUI

struct NombreTiempoPublicacion: View {
    var username: String
    
    var body: some View {
        HStack(spacing: 6){
            Text(username)
                .font(.subheadline)
                .fontWeight(.bold)
                .foregroundStyle(.primary)
            
            Text("20 h")
                .font(.subheadline)
                .foregroundStyle(.gray)
        }
    }
}

#Preview {
    NombreTiempoPublicacion(username: "juanperez")
        .background(.black)
        .preferredColorScheme(.dark)
}

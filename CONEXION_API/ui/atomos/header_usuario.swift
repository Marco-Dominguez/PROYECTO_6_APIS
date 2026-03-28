import SwiftUI

struct HeaderUsuario: View {
    var body: some View {
        HStack(alignment: .top) {
            AvatarPublicacion(tamaño: .grande)
            
            Spacer()
            
            Text("Seguir +")
                .font(.subheadline)
                .fontWeight(.bold)
                .foregroundStyle(.primary)
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(.gray, lineWidth: 1)
                )
        }
    }
}

#Preview {
    HeaderUsuario()
        .background(.black)
        .preferredColorScheme(.dark)
}

import SwiftUI

struct BotonResumenPerfil: View {
    var body: some View {
        Button {} label: {
            HStack {
                Spacer()
                Image(systemName: "pencil.line")
                Text("Resumen del perfil")
                    .fontWeight(.bold)
                Spacer()
            }
            .font(.subheadline)
            .foregroundStyle(.primary)
            .padding(.vertical, 10)
            .overlay(
                RoundedRectangle(cornerRadius: 20)
                    .stroke(.gray.opacity(0.5), lineWidth: 1)
            )
        }
    }
}

#Preview {
    BotonResumenPerfil()
        .background(.black)
        .preferredColorScheme(.dark)
}

import SwiftUI

struct ContadoresUsuario: View {
    var body: some View {
        HStack(spacing: 16) {
            HStack(spacing: 4) {
                Text("560")
                    .fontWeight(.bold)
                    .foregroundStyle(.white)
                Text("Siguiendo")
                    .foregroundStyle(.gray)
            }
            
            HStack(spacing: 4) {
                Text("155,8 mil")
                    .fontWeight(.bold)
                    .foregroundStyle(.white)
                Text("Seguidores")
                    .foregroundStyle(.gray)
            }
        }
        .font(.subheadline)
    }
}

#Preview {
    ContadoresUsuario()
        .background(.black)
        .preferredColorScheme(.dark)
}

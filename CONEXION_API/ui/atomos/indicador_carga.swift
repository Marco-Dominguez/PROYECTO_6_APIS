import SwiftUI

struct IndicadorCarga: View {
    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: "arrow.down.circle.fill")
                .resizable()
                .frame(width: 40, height: 40)
                .foregroundStyle(.gray)
                .symbolEffect(.bounce.down, options: .repeating)
            
            Text("Cargando...")
                .font(.subheadline)
                .foregroundStyle(.gray)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

#Preview {
    IndicadorCarga()
        .background(.black)
        .preferredColorScheme(.dark)
}

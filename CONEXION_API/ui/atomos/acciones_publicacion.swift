import SwiftUI

struct AccionesPublicacion: View {
    var cantidadComentarios: Int
    
    @State private var meGusta: Bool = false
    
    var body: some View {
        HStack(spacing: 16){
            Button{
                meGusta.toggle()
            } label: {
                HStack(spacing: 4){
                    Image(systemName: meGusta ? "heart.fill" : "heart")
                        .foregroundStyle(meGusta ? .red : .primary)
                    Text("\(cantidadComentarios)")
                        .font(.subheadline)
                        .foregroundStyle(.primary)
                }
            }
            .buttonStyle(.plain)
            
            HStack(spacing: 4){
                Image(systemName: "bubble.right")
                    .foregroundStyle(.primary)
                Text("\(cantidadComentarios)")
                    .font(.subheadline)
                    .foregroundStyle(.primary)
            }
            
            Image(systemName: "arrow.2.squarepath")
                .foregroundStyle(.primary)
            
            Image(systemName: "paperplane")
                .foregroundStyle(.primary)
            
            Spacer()
        }
        .font(.subheadline)
    }
}

#Preview {
    AccionesPublicacion(cantidadComentarios: 5)
        .background(.black)
        .preferredColorScheme(.dark)
}

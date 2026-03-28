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
                        .foregroundStyle(meGusta ? .red : .white)
                    Text("\(cantidadComentarios)")
                        .font(.subheadline)
                        .foregroundStyle(.white)
                }
            }
            
            HStack(spacing: 4){
                Image(systemName: "bubble.right")
                    .foregroundStyle(.white)
                Text("\(cantidadComentarios)")
                    .font(.subheadline)
                    .foregroundStyle(.white)
            }
            
            Image(systemName: "arrow.2.squarepath")
                .foregroundStyle(.white)
            
            Image(systemName: "paperplane")
                .foregroundStyle(.white)
            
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

import SwiftUI

struct VistaComentario: View {
    var comentario: Comentario
    
    @State private var meGusta: Bool = false
    
    var body: some View {
        HStack(alignment: .top, spacing: 10) {
            // avatar
            Image(systemName: "person.circle.fill")
                .resizable()
                .frame(width: 36, height: 36)
                .foregroundStyle(.gray)
            
            VStack(alignment: .leading, spacing: 6) {
                // nombre, email y opciones
                HStack {
                    HStack(spacing: 4) {
                        Text(comentario.name)
                            .font(.subheadline)
                            .fontWeight(.bold)
                            .foregroundStyle(.white)
                            .lineLimit(1)
                        
                        Text("@\(comentario.email)")
                            .font(.caption)
                            .foregroundStyle(.gray)
                            .lineLimit(1)
                    }
                    
                    Spacer()
                    
                    Image(systemName: "ellipsis")
                        .foregroundStyle(.gray)
                        .font(.caption)
                }
                
                // cuerpo
                Text(comentario.body)
                    .font(.subheadline)
                    .foregroundStyle(.white)
                    .multilineTextAlignment(.leading)
                
                // acciones
                HStack {
                    Image(systemName: "bubble.right")
                    
                    Spacer()
                    
                    Image(systemName: "arrow.2.squarepath")
                    
                    Spacer()
                    
                    Button {
                        meGusta.toggle()
                    } label: {
                        HStack(spacing: 4) {
                            Image(systemName: meGusta ? "heart.fill" : "heart")
                                .foregroundStyle(meGusta ? .red : .gray)
                            Text("2")
                        }
                    }
                    
                    Spacer()
                    
                    HStack(spacing: 4) {
                        Image(systemName: "chart.bar")
                        Text("0")
                    }
                    
                    Spacer()
                    
                    HStack(spacing: 12) {
                        Image(systemName: "bookmark")
                        Image(systemName: "square.and.arrow.up")
                    }
                }
                .font(.caption)
                .foregroundStyle(.gray)
                .padding(.top, 4)
            }
        }
        .padding(.vertical, 8)
    }
}

#Preview {
    let comentarioEjemplo = Comentario(
        postId: 1,
        id: 1,
        name: "Comentario de ejemplo",
        email: "ejemplo@correo.com",
        body: "Este es un comentario de prueba para el preview."
    )
    
    VistaComentario(comentario: comentarioEjemplo)
        .background(.black)
        .preferredColorScheme(.dark)
}

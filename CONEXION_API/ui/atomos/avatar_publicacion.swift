import SwiftUI

struct AvatarPublicacion: View {
    var tamaño: TamañoAvatar = .pequeno
    
    var body: some View {
        ZStack(alignment: .bottomTrailing){
            Image(systemName: "person.circle.fill")
                .resizable()
                .frame(width: tamaño.tamañoImagen, height: tamaño.tamañoImagen)
                .foregroundStyle(.gray)
                .clipShape(Circle())
            
            Image(systemName: "plus.circle.fill")
                .resizable()
                .frame(width: tamaño.tamañoIcono, height: tamaño.tamañoIcono)
                .foregroundStyle(.blue)
                .background(Circle().fill(.black).frame(width: tamaño.tamañoFondoIcono, height: tamaño.tamañoFondoIcono))
        }
    }
}

#Preview {
    VStack(spacing: 20) {
        AvatarPublicacion(tamaño: .pequeno)
        AvatarPublicacion(tamaño: .grande)
    }
    .background(.black)
    .preferredColorScheme(.dark)
}

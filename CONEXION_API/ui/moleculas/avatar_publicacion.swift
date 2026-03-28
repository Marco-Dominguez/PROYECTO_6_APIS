import SwiftUI

struct AvatarPublicacion: View {
    var body: some View {
        ZStack(alignment: .bottomTrailing){
            Image(systemName: "person.circle.fill")
                .resizable()
                .frame(width: 40, height: 40)
                .foregroundStyle(.gray)
                .clipShape(Circle())
            
            Image(systemName: "plus.circle.fill")
                .resizable()
                .frame(width: 14, height: 14)
                .foregroundStyle(.blue)
                .background(Circle().fill(.black).frame(width: 16, height: 16))
        }
    }
}

#Preview {
    AvatarPublicacion()
        .background(.black)
        .preferredColorScheme(.dark)
}

import SwiftUI

struct HeaderUsuario: View {
    var body: some View {
        HStack(alignment: .top) {
            Image(systemName: "person.circle.fill")
                .resizable()
                .frame(width: 60, height: 60)
                .foregroundStyle(.gray)
                .clipShape(Circle())
            
            Spacer()
            
            Text("Siguiendo")
                .font(.subheadline)
                .fontWeight(.bold)
                .foregroundStyle(.white)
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

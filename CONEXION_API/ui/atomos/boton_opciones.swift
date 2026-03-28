import SwiftUI

struct BotonOpciones: View {
    var body: some View {
        Button{} label: {
            Image(systemName: "ellipsis")
                .foregroundStyle(.white)
        }
    }
}

#Preview {
    BotonOpciones()
        .background(.black)
        .preferredColorScheme(.dark)
}

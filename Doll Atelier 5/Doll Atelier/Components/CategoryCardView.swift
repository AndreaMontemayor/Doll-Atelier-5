import SwiftUI

// Tarjeta reutilizable de categoría con el nombre al centro
struct CategoryCardView: View {
    let nombre: String

    var body: some View{
        Text(nombre)
            .font(.caption.bold())
            .multilineTextAlignment(.center)
            .foregroundStyle(Paleta.negroSuave)
            .frame(maxWidth: .infinity, minHeight: 60)
            .background(Paleta.grisClaro)
            .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}

#Preview {
    CategoryCardView(nombre: "Cuerpos")
        .padding()
}

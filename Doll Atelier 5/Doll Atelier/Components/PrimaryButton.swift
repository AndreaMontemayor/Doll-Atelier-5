import SwiftUI

// Botón principal reutilizable, con el color rosa de la paleta
struct PrimaryButton: View {
    let titulo: String
    let accion: () -> Void

    var body: some View{
        Button{
            accion()
        } label: {
            Text(titulo)
                .font(.headline)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 14)
                .background(Paleta.rosaEmpolvado)
                .foregroundStyle(Paleta.negroSuave)
                .clipShape(RoundedRectangle(cornerRadius: 12))
        }
    }
}

#Preview {
    PrimaryButton(titulo: "Agregar al carrito"){ }
        .padding()
}

import SwiftUI

// Tarjeta reutilizable: muestra imagen, nombre, precio y disponibilidad de un producto
struct ProductCardView: View {
    let producto: Producto

    var body: some View{
        HStack(spacing: 12){
            Image("muneca")
                .resizable()
                .scaledToFit()
                .frame(width: 60, height: 60)
                .background(Paleta.marfil)
                .clipShape(RoundedRectangle(cornerRadius: 8))

            VStack(alignment: .leading, spacing: 4){
                Text(producto.nombre)
                    .font(.subheadline.bold())
                    .foregroundStyle(Paleta.negroSuave)
                Text("$\(producto.precio) MXN")
                    .font(.footnote)
                    .foregroundStyle(Paleta.negroSuave)
                Text(producto.disponible ? "Disponible" : "Agotado")
                    .font(.caption)
                    .foregroundStyle(Paleta.negroSuave)
            }

            Spacer()
        }
        .padding(12)
        .background(Paleta.grisClaro)
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}

#Preview {
    ProductCardView(producto: DatosEjemplo.productos[0])
        .padding()
}

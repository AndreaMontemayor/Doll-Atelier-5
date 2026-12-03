import SwiftUI

// Productos de una sola categoría; se abre al presionar un cuadrito de Categorías en Inicio
struct CategoriaView: View {
    let nombre: String
    @Binding var carrito: [ItemCarrito]

    // Nombre completo de la categoría (por ejemplo "Cabezas" → "Cabezas y rostros")
    var categoria: String {
        DatosEjemplo.categorias.first{ c in
            c.hasPrefix(nombre)
        } ?? nombre
    }

    // Solo los productos que pertenecen a esta categoría
    var productos: [Producto] {
        DatosEjemplo.productos.filter{ producto in
            producto.categoria == categoria
        }
    }

    var body: some View{
        ScrollView{
            VStack(alignment: .leading, spacing: 12){
                Text("\(productos.count) productos")
                    .font(.footnote)
                    .foregroundStyle(Paleta.negroSuave)

                if productos.isEmpty{
                    Text("Aún no hay productos en esta categoría")
                        .foregroundStyle(Paleta.negroSuave)
                        .frame(maxWidth: .infinity)
                        .padding(.top, 40)
                }else{
                    ForEach(productos){ producto in
                        NavigationLink(destination: DetalleProductoView(producto: producto, carrito: $carrito)){
                            ProductCardView(producto: producto)
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
            .padding(20)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Paleta.marfil)
        .navigationTitle(categoria)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack{
        CategoriaView(nombre: "Cuerpos", carrito: .constant([]))
    }
}

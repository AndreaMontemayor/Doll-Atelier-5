import SwiftUI

// Catálogo: búsqueda, filtro por categoría, orden por precio y disponibilidad
struct CatalogoView: View {
    @Binding var carrito: [ItemCarrito]
    @State var busqueda = ""
    @State var categoriaSeleccionada = "Todas"
    @State var orden = 0            // 0 = sin orden, 1 = menor precio, 2 = mayor precio
    @State var soloDisponibles = false

    // Aplica los filtros y el orden a la lista de productos
    var productosFiltrados: [Producto] {
        var lista = DatosEjemplo.productos

        if categoriaSeleccionada != "Todas"{
            lista = lista.filter{ producto in
                producto.categoria == categoriaSeleccionada
            }
        }

        if busqueda.isEmpty == false{
            lista = lista.filter{ producto in
                producto.nombre.localizedCaseInsensitiveContains(busqueda)
            }
        }

        if soloDisponibles == true{
            lista = lista.filter{ producto in
                producto.disponible == true
            }
        }

        if orden == 1{
            lista.sort{ a, b in a.precio < b.precio }
        }
        if orden == 2{
            lista.sort{ a, b in a.precio > b.precio }
        }

        return lista
    }

    var body: some View{
        VStack(spacing: 12){
            TextField("Buscar por nombre", text: $busqueda)
                .padding(12)
                .background(Paleta.grisClaro)
                .clipShape(RoundedRectangle(cornerRadius: 12))

            HStack{
                Picker("Categoría", selection: $categoriaSeleccionada){
                    Text("Todas").tag("Todas")
                    ForEach(DatosEjemplo.categorias, id: \.self){ categoria in
                        Text(categoria).tag(categoria)
                    }
                }
                .pickerStyle(.menu)
                .tint(Paleta.negroSuave)

                Spacer()

                Toggle("Disponibles", isOn: $soloDisponibles)
                    .tint(Paleta.lavanda)
            }

            Picker("Orden", selection: $orden){
                Text("Sin orden").tag(0)
                Text("Menor precio").tag(1)
                Text("Mayor precio").tag(2)
            }
            .pickerStyle(.segmented)

            List(productosFiltrados){ producto in
                NavigationLink(destination: DetalleProductoView(producto: producto, carrito: $carrito)){
                    ProductCardView(producto: producto)
                }
                .listRowSeparator(.hidden)
                .listRowBackground(Color.clear)
            }
            .listStyle(.plain)
            .scrollContentBackground(.hidden)
        }
        .padding(.horizontal, 20)
        .background(Paleta.marfil)
        .navigationTitle("Catálogo")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack{
        CatalogoView(carrito: .constant([]))
    }
}

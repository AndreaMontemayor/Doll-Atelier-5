import SwiftUI

// Pantalla de inicio: logo, búsqueda, banner, categorías y populares
struct InicioView: View {
    @Binding var carrito: [ItemCarrito]
    @State var busqueda = ""
    @State var mostrarPersonalizar = false

    // Productos que coinciden con lo que se escribe en la búsqueda
    var resultados: [Producto] {
        DatosEjemplo.productos.filter{ producto in
            producto.nombre.localizedCaseInsensitiveContains(busqueda)
        }
    }

    var body: some View{
        ScrollView{
            VStack(alignment: .leading, spacing: 20){
                HStack(spacing: 10){
                    Image("logo")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 44, height: 44)
                        .clipShape(Circle())
                    Text("DOLL ATELIER")
                        .font(.system(.title2, design: .serif).bold())
                        .foregroundStyle(Paleta.negroSuave)
                }

                TextField("Buscar muñecas", text: $busqueda)
                    .padding(12)
                    .background(Paleta.grisClaro)
                    .clipShape(RoundedRectangle(cornerRadius: 12))

                if busqueda.isEmpty == false{
                    // Mientras se escribe, aquí aparecen los resultados
                    ForEach(resultados){ producto in
                        NavigationLink(destination: DetalleProductoView(producto: producto, carrito: $carrito)){
                            ProductCardView(producto: producto)
                        }
                        .buttonStyle(.plain)
                    }
                }else{
                    banner

                    Text("Categorías")
                        .font(.headline)
                    HStack(spacing: 8){
                        ForEach(["Cuerpos", "Cabezas", "Ojos", "Pelucas"], id: \.self){ nombre in
                            // Cada cuadrito abre la lista de productos de su categoría
                            NavigationLink(destination: CategoriaView(nombre: nombre, carrito: $carrito)){
                                CategoryCardView(nombre: nombre)
                            }
                            .buttonStyle(.plain)
                        }
                    }

                    Text("Populares")
                        .font(.headline)
                    ForEach(DatosEjemplo.productos.prefix(2)){ producto in
                        NavigationLink(destination: DetalleProductoView(producto: producto, carrito: $carrito)){
                            ProductCardView(producto: producto)
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
            .padding(20)
        }
        .background(Paleta.marfil)
        .navigationTitle("Inicio")
        .navigationBarTitleDisplayMode(.inline)
        .sheet(isPresented: $mostrarPersonalizar){
            PersonalizarView(carrito: $carrito)
        }
    }

    // Banner: un fondo lavanda con el texto encima (ZStack)
    var banner: some View{
        ZStack(alignment: .leading){
            RoundedRectangle(cornerRadius: 16)
                .fill(Paleta.lavanda)

            VStack(alignment: .leading, spacing: 8){
                Text("Nueva colección")
                    .font(.title2.bold())
                Text("Cuerpos y cabezas de resina")
                    .font(.subheadline)
                PrimaryButton(titulo: "Personalizar muñeca"){
                    mostrarPersonalizar = true
                }
                .frame(width: 200)
            }
            .padding(20)
        }
        .frame(height: 170)
        .foregroundStyle(Paleta.negroSuave)
    }
}

#Preview {
    NavigationStack{
        InicioView(carrito: .constant([]))
    }
}

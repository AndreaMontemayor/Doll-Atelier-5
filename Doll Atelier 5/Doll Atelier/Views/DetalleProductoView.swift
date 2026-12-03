import SwiftUI

// Detalle de un producto: imagen, datos, cantidad y botón para agregar al carrito
struct DetalleProductoView: View {
    let producto: Producto
    @Binding var carrito: [ItemCarrito]
    @State var cantidad = 1

    var body: some View{
        ScrollView{
            VStack(alignment: .leading, spacing: 16){
                Image("muneca")
                    .resizable()
                    .scaledToFit()
                    .frame(maxWidth: .infinity)
                    .frame(height: 260)
                    .background(Paleta.grisClaro)
                    .clipShape(RoundedRectangle(cornerRadius: 16))

                Text(producto.nombre)
                    .font(.title2.bold())
                Text("$\(producto.precio) MXN")
                    .font(.title3)

                HStack{
                    Text(producto.categoria)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 6)
                        .background(Paleta.grisClaro)
                        .clipShape(Capsule())
                    Text(producto.disponible ? "Disponible" : "Agotado")
                        .padding(.horizontal, 10)
                        .padding(.vertical, 6)
                        .background(Paleta.lavanda)
                        .clipShape(Capsule())
                }
                .font(.caption)

                Text(producto.descripcion)

                HStack{
                    Text("Cantidad")
                        .font(.headline)
                    Spacer()
                    Button("−"){
                        if cantidad > 1{
                            cantidad -= 1
                        }
                    }
                    Text("\(cantidad)")
                        .frame(width: 30)
                    Button("+"){
                        cantidad += 1
                    }
                }

                PrimaryButton(titulo: "Agregar al carrito"){
                    agregarAlCarrito()
                }
                .disabled(producto.disponible == false)
            }
            .padding(20)
        }
        .background(Paleta.marfil)
        .navigationTitle("Detalle")
        .navigationBarTitleDisplayMode(.inline)
    }

    // Si el producto ya está en el carrito, solo se suma la cantidad
    func agregarAlCarrito(){
        var lista = carrito
        if let indice = lista.firstIndex(where: { item in item.nombre == producto.nombre }){
            lista[indice].cantidad += cantidad
        }else{
            lista.append(ItemCarrito(nombre: producto.nombre, precio: producto.precio, cantidad: cantidad))
        }
        carrito = lista
    }
}

#Preview {
    NavigationStack{
        DetalleProductoView(producto: DatosEjemplo.productos[0], carrito: .constant([]))
    }
}

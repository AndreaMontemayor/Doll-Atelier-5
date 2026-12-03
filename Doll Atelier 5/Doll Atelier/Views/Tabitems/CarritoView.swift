import SwiftUI

// Carrito: productos agregados, cantidades, subtotal y confirmación del pedido
struct CarritoView: View {
    @Binding var carrito: [ItemCarrito]
    @Binding var pedidos: [Pedido]

    // Suma de precio por cantidad de cada producto
    var subtotal: Int {
        carrito.reduce(0){ total, item in
            total + item.precio * item.cantidad
        }
    }

    var body: some View{
        VStack{
            if carrito.isEmpty{
                Spacer()
                Text("Tu carrito está vacío")
                    .foregroundStyle(Paleta.negroSuave)
                Spacer()
            }else{
                List{
                    ForEach(carrito){ item in
                        HStack{
                            VStack(alignment: .leading, spacing: 4){
                                Text(item.nombre)
                                    .font(.subheadline.bold())
                                Text("$\(item.precio) MXN")
                                    .font(.footnote)
                            }

                            Spacer()

                            Button("−"){
                                cambiarCantidad(item, -1)
                            }
                            Text("\(item.cantidad)")
                                .frame(width: 24)
                            Button("+"){
                                cambiarCantidad(item, 1)
                            }

                            Button("Eliminar", role: .destructive){
                                eliminar(item)
                            }
                            .font(.footnote)
                        }
                        .buttonStyle(.borderless)
                        .listRowBackground(Paleta.grisClaro)
                    }
                }
                .scrollContentBackground(.hidden)

                VStack(spacing: 12){
                    HStack{
                        Text("Subtotal")
                        Spacer()
                        Text("$\(subtotal) MXN")
                    }
                    HStack{
                        Text("Total")
                            .font(.headline)
                        Spacer()
                        Text("$\(subtotal) MXN")
                            .font(.headline)
                    }
                    PrimaryButton(titulo: "Confirmar pedido"){
                        confirmarPedido()
                    }
                }
                .padding(20)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Paleta.marfil)
        .navigationTitle("Carrito")
        .navigationBarTitleDisplayMode(.inline)
    }

    // Sube o baja la cantidad; si llega a cero, el producto sale del carrito
    func cambiarCantidad(_ item: ItemCarrito, _ cambio: Int){
        var lista = carrito
        if let indice = lista.firstIndex(where: { x in x.id == item.id }){
            lista[indice].cantidad += cambio
            if lista[indice].cantidad < 1{
                lista.remove(at: indice)
            }
        }
        carrito = lista
    }

    func eliminar(_ item: ItemCarrito){
        carrito.removeAll{ x in
            x.id == item.id
        }
    }

    // Crea un pedido nuevo con lo que hay en el carrito y vacía el carrito
    func confirmarPedido(){
        let numero = (pedidos.last?.numero ?? 1000) + 1
        let nuevo = Pedido(numero: numero, fecha: "29 nov 2026", total: subtotal, estado: "Pendiente", items: carrito)
        pedidos.append(nuevo)
        carrito.removeAll()
    }
}

#Preview {
    NavigationStack{
        CarritoView(carrito: .constant(DatosEjemplo.pedidosIniciales[1].items), pedidos: .constant(DatosEjemplo.pedidosIniciales))
    }
}

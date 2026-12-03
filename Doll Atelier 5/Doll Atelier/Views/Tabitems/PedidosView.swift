import SwiftUI

// Historial de pedidos: cada fila lleva al detalle para revisar el pedido o cambiar su estado
struct PedidosView: View {
    @Binding var pedidos: [Pedido]

    var body: some View{
        Group{
            if pedidos.isEmpty{
                Text("Aún no tienes pedidos")
                    .foregroundStyle(Paleta.negroSuave)
            }else{
                List{
                    ForEach($pedidos){ $pedido in
                        NavigationLink(destination: DetallePedidoView(pedido: $pedido)){
                            VStack(alignment: .leading, spacing: 6){
                                Text("Pedido #\(pedido.numero)")
                                    .font(.subheadline.bold())
                                Text("\(pedido.fecha) · $\(pedido.total) MXN")
                                    .font(.footnote)
                                Text(pedido.estado)
                                    .font(.caption)
                                    .padding(.horizontal, 8)
                                    .padding(.vertical, 4)
                                    .background(pedido.estado == "Cancelado" ? Paleta.rosaEmpolvado : Paleta.lavanda)
                                    .clipShape(Capsule())
                            }
                        }
                        .listRowBackground(Paleta.grisClaro)
                    }
                }
                .scrollContentBackground(.hidden)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Paleta.marfil)
        .navigationTitle("Pedidos")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack{
        PedidosView(pedidos: .constant(DatosEjemplo.pedidosIniciales))
    }
}

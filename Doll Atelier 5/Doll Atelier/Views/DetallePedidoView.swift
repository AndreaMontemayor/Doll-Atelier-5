import SwiftUI

// Detalle de un pedido: productos, total y estado que se puede cambiar con un Picker
struct DetallePedidoView: View {
    @Binding var pedido: Pedido
    @Environment(\.dismiss) var dismiss
    @State var confirmarCancelacion = false

    // Solo se puede cancelar mientras el pedido no ha salido
    var sePuedeCancelar: Bool {
        pedido.estado == "Pendiente" || pedido.estado == "Confirmado" || pedido.estado == "En preparación"
    }

    var body: some View{
        ScrollView{
            VStack(alignment: .leading, spacing: 16){
                Text("Pedido #\(pedido.numero)")
                    .font(.title2.bold())
                Text("Fecha: \(pedido.fecha)")

                Text("Estado del pedido")
                    .font(.headline)
                if pedido.estado == "Cancelado"{
                    Text("Cancelado")
                        .font(.subheadline.bold())
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(Paleta.rosaEmpolvado)
                        .clipShape(Capsule())
                }else{
                    Picker("Estado", selection: $pedido.estado){
                        ForEach(DatosEjemplo.estados, id: \.self){ estado in
                            Text(estado).tag(estado)
                        }
                    }
                    .pickerStyle(.menu)
                    .tint(Paleta.negroSuave)
                }

                Text("Productos")
                    .font(.headline)
                ForEach(pedido.items){ item in
                    HStack{
                        Text("\(item.nombre) × \(item.cantidad)")
                        Spacer()
                        Text("$\(item.precio * item.cantidad)")
                    }
                }

                HStack{
                    Text("Total")
                        .font(.headline)
                    Spacer()
                    Text("$\(pedido.total) MXN")
                        .font(.headline)
                }

                // Cancelar pedido: pide confirmación y lo marca como Cancelado
                if sePuedeCancelar{
                    Button{
                        confirmarCancelacion = true
                    } label: {
                        Label("Cancelar pedido", systemImage: "xmark.circle")
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 14)
                            .background(Paleta.grisClaro)
                            .foregroundStyle(Paleta.negroSuave)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                            .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(Paleta.rosaEmpolvado, lineWidth: 2)
                            )
                    }
                    .padding(.top, 10)
                }else if pedido.estado != "Cancelado"{
                    Text("Este pedido ya fue enviado y no se puede cancelar.")
                        .font(.footnote)
                        .foregroundStyle(Paleta.negroSuave.opacity(0.7))
                        .padding(.top, 10)
                }
            }
            .padding(20)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Paleta.marfil)
        .navigationTitle("Detalle del pedido")
        .navigationBarTitleDisplayMode(.inline)
        .alert("¿Cancelar pedido #\(pedido.numero)?", isPresented: $confirmarCancelacion){
            Button("No, conservar", role: .cancel){ }
            Button("Sí, cancelar", role: .destructive){
                pedido.estado = "Cancelado"
                dismiss()
            }
        } message: {
            Text("Esta acción no se puede deshacer.")
        }
    }
}

#Preview {
    NavigationStack{
        DetallePedidoView(pedido: .constant(DatosEjemplo.pedidosIniciales[0]))
    }
}

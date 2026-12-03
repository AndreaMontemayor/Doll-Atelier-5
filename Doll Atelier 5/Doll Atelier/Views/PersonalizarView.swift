import SwiftUI

// Hoja modal para armar una muñeca con 5 componentes y ver el precio estimado
struct PersonalizarView: View {
    @Binding var carrito: [ItemCarrito]
    @Environment(\.dismiss) var dismiss

    // Índice de la opción elegida en cada Picker
    @State var cuerpo = 0
    @State var tamano = 1
    @State var cabeza = 0
    @State var ojos = 0
    @State var peluca = 1

    // Suma el precio de las 5 opciones elegidas
    var precioEstimado: Int {
        DatosEjemplo.cuerpos[cuerpo].precio
            + DatosEjemplo.tamanos[tamano].precio
            + DatosEjemplo.cabezas[cabeza].precio
            + DatosEjemplo.ojos[ojos].precio
            + DatosEjemplo.pelucas[peluca].precio
    }

    var body: some View{
        NavigationStack{
            ScrollView{
                VStack(alignment: .leading, spacing: 16){
                    selector("Cuerpo", DatosEjemplo.cuerpos, $cuerpo)
                    selector("Tamaño", DatosEjemplo.tamanos, $tamano)
                    selector("Cabeza", DatosEjemplo.cabezas, $cabeza)
                    selector("Ojos", DatosEjemplo.ojos, $ojos)
                    selector("Peluca", DatosEjemplo.pelucas, $peluca)

                    VStack(alignment: .leading, spacing: 4){
                        Text("Precio estimado")
                            .font(.footnote)
                        Text("$\(precioEstimado) MXN")
                            .font(.title3.bold())
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(16)
                    .background(Paleta.grisClaro)
                    .clipShape(RoundedRectangle(cornerRadius: 12))

                    PrimaryButton(titulo: "Agregar al carrito"){
                        agregarAlCarrito()
                    }
                }
                .padding(20)
            }
            .background(Paleta.marfil)
            .navigationTitle("Personalizar")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar{
                ToolbarItem(placement: .cancellationAction){
                    Button("Cancelar"){
                        dismiss()
                    }
                }
            }
        }
    }

    // Un título con su Picker de opciones
    func selector(_ titulo: String, _ opciones: [OpcionPersonalizacion], _ seleccion: Binding<Int>) -> some View{
        VStack(alignment: .leading, spacing: 6){
            Text(titulo)
                .font(.subheadline.bold())
            Picker(titulo, selection: seleccion){
                ForEach(opciones.indices, id: \.self){ i in
                    Text(opciones[i].nombre).tag(i)
                }
            }
            .pickerStyle(.menu)
            .tint(Paleta.negroSuave)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    // Agrega la muñeca armada al carrito como un solo producto y cierra la hoja
    func agregarAlCarrito(){
        carrito.append(ItemCarrito(nombre: "Muñeca personalizada", precio: precioEstimado, cantidad: 1))
        dismiss()
    }
}

#Preview {
    PersonalizarView(carrito: .constant([]))
}

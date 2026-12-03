import SwiftUI

// Perfil del cliente: datos de contacto, notificaciones y accesos
struct PerfilView: View {
    @Binding var sesionIniciada: Bool
    @State var nombre = "Cliente de prueba"
    @State var correo = "cliente@correo.com"
    @State var notificaciones = true
    @State var confirmarSalida = false

    var body: some View{
        ScrollView{
            VStack(alignment: .leading, spacing: 16){
                ZStack{
                    Circle()
                        .fill(Paleta.lavanda)
                        .frame(width: 84, height: 84)
                    Text("CP")
                        .font(.title2.bold())
                        .foregroundStyle(Paleta.negroSuave)
                }
                .frame(maxWidth: .infinity)

                Text("Nombre")
                    .font(.subheadline.bold())
                TextField("Nombre", text: $nombre)
                    .padding(12)
                    .background(Paleta.grisClaro)
                    .clipShape(RoundedRectangle(cornerRadius: 12))

                Text("Correo")
                    .font(.subheadline.bold())
                TextField("Correo", text: $correo)
                    .padding(12)
                    .background(Paleta.grisClaro)
                    .clipShape(RoundedRectangle(cornerRadius: 12))

                Toggle("Notificaciones", isOn: $notificaciones)
                    .tint(Paleta.lavanda)

                Text("Cuenta")
                    .font(.headline)
                ForEach(["Historial de compras", "Información de contacto", "Configuración"], id: \.self){ fila in
                    HStack{
                        Text(fila)
                        Spacer()
                        Image(systemName: "chevron.right")
                    }
                    .padding(12)
                    .background(Paleta.grisClaro)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                }

                // Regresa a la pantalla de inicio de sesión
                Button{
                    confirmarSalida = true
                } label: {
                    Label("Cerrar sesión", systemImage: "rectangle.portrait.and.arrow.right")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(Paleta.lavanda)
                        .foregroundStyle(Paleta.negroSuave)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                }
                .padding(.top, 10)
            }
            .padding(20)
        }
        .background(Paleta.marfil)
        .navigationTitle("Perfil")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar{
            ToolbarItem(placement: .topBarTrailing){
                Button{
                    confirmarSalida = true
                } label: {
                    Image(systemName: "rectangle.portrait.and.arrow.right")
                }
                .tint(Paleta.negroSuave)
            }
        }
        .alert("¿Cerrar sesión?", isPresented: $confirmarSalida){
            Button("Cancelar", role: .cancel){ }
            Button("Cerrar sesión", role: .destructive){
                sesionIniciada = false
            }
        } message: {
            Text("Volverás a la pantalla de inicio de sesión.")
        }
    }
}

#Preview {
    NavigationStack{
        PerfilView(sesionIniciada: .constant(true))
    }
}

import SwiftUI

// Hoja que se sobrepone al login para registrar un usuario nuevo con todos sus datos
struct RegistroView: View {
    @Binding var usuarios: [Usuario]
    var alCrear: (Usuario) -> Void = { _ in }
    @Environment(\.dismiss) var dismiss

    @State var nombre = ""
    @State var usuario = ""
    @State var correo = ""
    @State var telefono = ""
    @State var contrasena = ""
    @State var confirmar = ""
    @State var mensajeError = ""
    @State var usuarioCreado: Usuario? = nil
    @State var mostrarConfirmacion = false

    var body: some View{
        NavigationStack{
            ScrollView{
                VStack(alignment: .leading, spacing: 14){
                    Text("Llena tus datos para crear tu perfil")
                        .font(.subheadline)

                    campo("Nombre completo", texto: $nombre)
                    campo("Nombre de usuario", texto: $usuario)
                    campo("Correo", texto: $correo)
                    campo("Teléfono", texto: $telefono)
                    campo("Contraseña", texto: $contrasena, oculto: true)
                    campo("Confirmar contraseña", texto: $confirmar, oculto: true)

                    if mensajeError.isEmpty == false{
                        Label(mensajeError, systemImage: "exclamationmark.circle")
                            .font(.footnote)
                            .padding(10)
                            .frame(maxWidth: .infinity)
                            .background(Paleta.rosaEmpolvado.opacity(0.4))
                            .clipShape(RoundedRectangle(cornerRadius: 10))
                    }

                    PrimaryButton(titulo: "Crear usuario"){
                        crearUsuario()
                    }
                    .padding(.top, 6)
                }
                .foregroundStyle(Paleta.negroSuave)
                .padding(20)
            }
            .background(Paleta.marfil)
            .navigationTitle("Nuevo usuario")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar{
                ToolbarItem(placement: .cancellationAction){
                    Button("Cancelar"){
                        dismiss()
                    }
                }
            }
            // Confirmación al crear el usuario, con su botón para ir a iniciar sesión
            .alert("¡Usuario creado!", isPresented: $mostrarConfirmacion){
                Button("Iniciar sesión"){
                    if let nuevo = usuarioCreado{
                        alCrear(nuevo)
                    }
                    dismiss()
                }
            } message: {
                Text("Tu cuenta \(usuarioCreado?.usuario ?? "") está lista. Escribe tu contraseña para entrar.")
            }
        }
    }

    // Un título con su caja de texto (o de contraseña)
    func campo(_ titulo: String, texto: Binding<String>, oculto: Bool = false) -> some View{
        VStack(alignment: .leading, spacing: 6){
            Text(titulo)
                .font(.subheadline.bold())
            Group{
                if oculto{
                    SecureField(titulo, text: texto)
                }else{
                    TextField(titulo, text: texto)
                        .textInputAutocapitalization(titulo == "Nombre completo" ? TextInputAutocapitalization.words : TextInputAutocapitalization.never)
                        .autocorrectionDisabled()
                }
            }
            .padding(12)
            .background(Paleta.grisClaro)
            .clipShape(RoundedRectangle(cornerRadius: 12))
        }
    }

    // Revisa los datos; si todo está bien, agrega el usuario y muestra la confirmación
    func crearUsuario(){
        let nombreUsuario = usuario.trimmingCharacters(in: .whitespaces)

        if nombre.isEmpty || nombreUsuario.isEmpty || correo.isEmpty || telefono.isEmpty || contrasena.isEmpty{
            mensajeError = "Completa todos los campos"
            return
        }
        if correo.contains("@") == false{
            mensajeError = "Escribe un correo válido"
            return
        }
        if contrasena.count < 4{
            mensajeError = "La contraseña debe tener al menos 4 caracteres"
            return
        }
        if contrasena != confirmar{
            mensajeError = "Las contraseñas no coinciden"
            return
        }
        let repetido = usuarios.contains{ u in
            u.usuario.lowercased() == nombreUsuario.lowercased()
        }
        if repetido{
            mensajeError = "Ese nombre de usuario ya existe"
            return
        }

        let nuevo = Usuario(nombre: nombre, usuario: nombreUsuario, correo: correo, telefono: telefono, contrasena: contrasena)
        usuarios.append(nuevo)
        usuarioCreado = nuevo
        mensajeError = ""
        mostrarConfirmacion = true
    }
}

#Preview {
    RegistroView(usuarios: .constant(DatosEjemplo.usuariosIniciales))
}

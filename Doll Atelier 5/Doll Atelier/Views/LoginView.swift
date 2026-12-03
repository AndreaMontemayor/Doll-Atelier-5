import SwiftUI

// Pantalla de inicio de sesión: usuario, contraseña y acceso para crear un usuario nuevo
struct LoginView: View {
    @Binding var usuarios: [Usuario]
    @Binding var sesionIniciada: Bool
    @State var usuario = ""
    @State var contrasena = ""
    @State var mostrarError = false
    @State var mostrarRegistro = false

    var body: some View{
        ScrollView{
            VStack(spacing: 20){
                Image("logo")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 130, height: 130)
                    .clipShape(Circle())
                    .shadow(color: Paleta.negroSuave.opacity(0.15), radius: 8, y: 4)
                    .padding(.top, 40)

                Text("DOLL ATELIER")
                    .font(.system(.title, design: .serif).bold())
                    .foregroundStyle(Paleta.negroSuave)

                Text("Inicia sesión para continuar")
                    .font(.subheadline)
                    .foregroundStyle(Paleta.negroSuave)

                VStack(alignment: .leading, spacing: 8){
                    Text("Usuario")
                        .font(.subheadline.bold())
                    TextField("Nombre de usuario", text: $usuario)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                        .padding(12)
                        .background(Paleta.grisClaro)
                        .clipShape(RoundedRectangle(cornerRadius: 12))

                    Text("Contraseña")
                        .font(.subheadline.bold())
                        .padding(.top, 8)
                    SecureField("Contraseña", text: $contrasena)
                        .padding(12)
                        .background(Paleta.grisClaro)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                }
                .foregroundStyle(Paleta.negroSuave)

                if mostrarError{
                    Label("Usuario o contraseña incorrectos", systemImage: "exclamationmark.circle")
                        .font(.footnote)
                        .foregroundStyle(Paleta.negroSuave)
                        .padding(10)
                        .frame(maxWidth: .infinity)
                        .background(Paleta.rosaEmpolvado.opacity(0.4))
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                }

                PrimaryButton(titulo: "Iniciar sesión"){
                    iniciarSesion()
                }

                // Apartado de abajo: abre la hoja para registrar un usuario nuevo
                VStack(spacing: 6){
                    Text("¿Nuevo usuario?")
                        .font(.footnote)
                    Button("Crear una cuenta"){
                        mostrarRegistro = true
                    }
                    .font(.subheadline.bold())
                }
                .foregroundStyle(Paleta.negroSuave)
                .padding(.top, 10)

                Text("Prueba: cliente / 1234")
                    .font(.caption)
                    .foregroundStyle(Paleta.negroSuave.opacity(0.6))
            }
            .padding(20)
        }
        .background(Paleta.marfil)
        .sheet(isPresented: $mostrarRegistro){
            RegistroView(usuarios: $usuarios, alCrear: { nuevo in
                // Al crear la cuenta se regresa aquí con el usuario ya escrito
                usuario = nuevo.usuario
                contrasena = ""
                mostrarError = false
            })
        }
    }

    // Busca un usuario con ese nombre y contraseña; si existe, entra a la app
    func iniciarSesion(){
        let nombre = usuario.trimmingCharacters(in: .whitespaces).lowercased()
        let existe = usuarios.contains{ u in
            u.usuario.lowercased() == nombre && u.contrasena == contrasena
        }
        if existe{
            mostrarError = false
            sesionIniciada = true
        }else{
            mostrarError = true
        }
    }
}

#Preview {
    LoginView(usuarios: .constant(DatosEjemplo.usuariosIniciales), sesionIniciada: .constant(false))
}

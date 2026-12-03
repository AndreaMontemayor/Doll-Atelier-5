import Foundation

// Un usuario registrado en la app
struct Usuario: Identifiable {
    let id = UUID()
    let nombre: String
    let usuario: String
    let correo: String
    let telefono: String
    let contrasena: String
}

// Usuario de prueba para poder entrar sin registrarse
extension DatosEjemplo {
    static let usuariosIniciales: [Usuario] = [
        Usuario(nombre: "Cliente de prueba", usuario: "cliente", correo: "cliente@correo.com", telefono: "5512345678", contrasena: "1234")
    ]
}

import SwiftUI

// Punto de entrada de la app: primero el inicio de sesión y, al entrar, la pantalla principal
@main
struct DollAtelierApp: App{
    @State var usuarios: [Usuario] = DatosEjemplo.usuariosIniciales
    @State var sesionIniciada = false

    var body: some Scene{
        WindowGroup{
            if sesionIniciada{
                MainTabView(sesionIniciada: $sesionIniciada)
            }else{
                LoginView(usuarios: $usuarios, sesionIniciada: $sesionIniciada)
            }
        }
    }
}

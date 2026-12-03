import SwiftUI

// Pantalla raíz: 5 pestañas, cada una con su propio NavigationStack.
// El carrito y los pedidos viven aquí para que todas las pestañas los compartan.
struct MainTabView: View {
    @Binding var sesionIniciada: Bool
    @State var carrito: [ItemCarrito] = []
    @State var pedidos: [Pedido] = DatosEjemplo.pedidosIniciales

    var body: some View{
        TabView{
            NavigationStack{
                InicioView(carrito: $carrito)
            }
            .tabItem{
                Label("Inicio", systemImage: "house")
            }

            NavigationStack{
                CatalogoView(carrito: $carrito)
            }
            .tabItem{
                Label("Catálogo", systemImage: "square.grid.2x2")
            }

            NavigationStack{
                CarritoView(carrito: $carrito, pedidos: $pedidos)
            }
            .tabItem{
                Label("Carrito", systemImage: "cart")
            }

            NavigationStack{
                PedidosView(pedidos: $pedidos)
            }
            .tabItem{
                Label("Pedidos", systemImage: "shippingbox")
            }

            NavigationStack{
                PerfilView(sesionIniciada: $sesionIniciada)
            }
            .tabItem{
                Label("Perfil", systemImage: "person")
            }
        }
        .tint(Paleta.negroSuave)
    }
}

#Preview {
    MainTabView(sesionIniciada: .constant(true))
}

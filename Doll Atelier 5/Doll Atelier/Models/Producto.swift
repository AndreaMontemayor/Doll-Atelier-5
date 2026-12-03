import Foundation

// Un producto del catálogo
struct Producto: Identifiable {
    let id: Int
    let nombre: String
    let descripcion: String
    let precio: Int
    let categoria: String
    let disponible: Bool
}

// Un producto dentro del carrito, con la cantidad que el cliente eligió
struct ItemCarrito: Identifiable {
    let id = UUID()
    let nombre: String
    let precio: Int
    var cantidad: Int
}

// Un pedido ya confirmado
struct Pedido: Identifiable {
    let id = UUID()
    let numero: Int
    let fecha: String
    let total: Int
    var estado: String
    let items: [ItemCarrito]
}

// Una opción de personalización con su precio
struct OpcionPersonalizacion: Identifiable {
    let id = UUID()
    let nombre: String
    let precio: Int
}

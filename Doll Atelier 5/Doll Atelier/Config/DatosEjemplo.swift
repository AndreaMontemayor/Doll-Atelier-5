import Foundation

// Datos de prueba: toda la app se alimenta de aquí, sin base de datos ni servidor
enum DatosEjemplo {
    static let categorias = [
        "Muñecas completas", "Cuerpos", "Cabezas y rostros", "Manos y pies",
        "Ojos", "Pelucas", "Maquillaje", "Ropa y accesorios"
    ]

    static let productos: [Producto] = [
        Producto(id: 1, nombre: "Cuerpo femenino 60 cm", descripcion: "Cuerpo de resina articulado, listo para personalizar.", precio: 4200, categoria: "Cuerpos", disponible: true),
        Producto(id: 2, nombre: "Cuerpo masculino 60 cm", descripcion: "Cuerpo de resina articulado con torso masculino.", precio: 4400, categoria: "Cuerpos", disponible: true),
        Producto(id: 3, nombre: "Cuerpo infantil 45 cm", descripcion: "Cuerpo pequeño de resina con proporciones infantiles.", precio: 3000, categoria: "Cuerpos", disponible: true),
        Producto(id: 4, nombre: "Cabeza con maquillaje natural", descripcion: "Cabeza de resina con maquillaje suave.", precio: 1850, categoria: "Cabezas y rostros", disponible: true),
        Producto(id: 5, nombre: "Cabeza sin maquillaje", descripcion: "Cabeza de resina lista para maquillar.", precio: 1200, categoria: "Cabezas y rostros", disponible: true),
        Producto(id: 6, nombre: "Faceplate sonriente", descripcion: "Rostro intercambiable con expresión sonriente.", precio: 900, categoria: "Cabezas y rostros", disponible: false),
        Producto(id: 7, nombre: "Manos abiertas", descripcion: "Par de manos abiertas, articuladas.", precio: 650, categoria: "Manos y pies", disponible: true),
        Producto(id: 8, nombre: "Pies con base articulada", descripcion: "Par de pies con base para sostener la muñeca.", precio: 780, categoria: "Manos y pies", disponible: true),
        Producto(id: 9, nombre: "Ojos acrílicos 14 mm", descripcion: "Ojos acrílicos con brillo natural.", precio: 300, categoria: "Ojos", disponible: true),
        Producto(id: 10, nombre: "Ojos de vidrio 16 mm", descripcion: "Ojos de vidrio con acabado profundo.", precio: 800, categoria: "Ojos", disponible: true),
        Producto(id: 11, nombre: "Peluca larga ondulada", descripcion: "Peluca de fibra resistente, largo a la cintura.", precio: 1200, categoria: "Pelucas", disponible: false),
        Producto(id: 12, nombre: "Peluca corta lisa", descripcion: "Peluca de fibra de largo corto.", precio: 900, categoria: "Pelucas", disponible: true),
        Producto(id: 13, nombre: "Face-up fantasía", descripcion: "Maquillaje artístico personalizado.", precio: 700, categoria: "Maquillaje", disponible: true),
        Producto(id: 14, nombre: "Vestido de lino", descripcion: "Vestido sencillo de lino para muñeca de 60 cm.", precio: 850, categoria: "Ropa y accesorios", disponible: true),
        Producto(id: 15, nombre: "Muñeca BJD completa 60 cm", descripcion: "Muñeca terminada, con cuerpo, cabeza, ojos y peluca.", precio: 8900, categoria: "Muñecas completas", disponible: true)
    ]

    static let estados = ["Pendiente", "Confirmado", "En preparación", "Enviado", "Entregado"]

    // Opciones de personalización: el índice 0 es la opción por defecto
    static let cuerpos = [
        OpcionPersonalizacion(nombre: "Femenino", precio: 4200),
        OpcionPersonalizacion(nombre: "Masculino", precio: 4400),
        OpcionPersonalizacion(nombre: "Infantil", precio: 3000)
    ]

    static let tamanos = [
        OpcionPersonalizacion(nombre: "45 cm", precio: 0),
        OpcionPersonalizacion(nombre: "60 cm", precio: 650),
        OpcionPersonalizacion(nombre: "70 cm", precio: 1400)
    ]

    static let cabezas = [
        OpcionPersonalizacion(nombre: "Sin maquillaje", precio: 0),
        OpcionPersonalizacion(nombre: "Con maquillaje", precio: 1850),
        OpcionPersonalizacion(nombre: "Faceplate", precio: 1200)
    ]

    static let ojos = [
        OpcionPersonalizacion(nombre: "Acrílicos", precio: 300),
        OpcionPersonalizacion(nombre: "Vidrio", precio: 800)
    ]

    static let pelucas = [
        OpcionPersonalizacion(nombre: "Largo corto", precio: 900),
        OpcionPersonalizacion(nombre: "Largo medio", precio: 1200),
        OpcionPersonalizacion(nombre: "Largo ondulado", precio: 1500)
    ]

    // Pedidos de ejemplo para la pestaña Pedidos
    static let pedidosIniciales: [Pedido] = [
        Pedido(numero: 1024, fecha: "12 nov 2026", total: 5400, estado: "Entregado", items: [
            ItemCarrito(nombre: "Cuerpo femenino 60 cm", precio: 4200, cantidad: 1),
            ItemCarrito(nombre: "Cabeza sin maquillaje", precio: 1200, cantidad: 1)
        ]),
        Pedido(numero: 1025, fecha: "20 nov 2026", total: 4250, estado: "Enviado", items: [
            ItemCarrito(nombre: "Peluca larga ondulada", precio: 1200, cantidad: 2),
            ItemCarrito(nombre: "Cabeza con maquillaje natural", precio: 1850, cantidad: 1)
        ]),
        Pedido(numero: 1026, fecha: "28 nov 2026", total: 4200, estado: "Pendiente", items: [
            ItemCarrito(nombre: "Cuerpo femenino 60 cm", precio: 4200, cantidad: 1)
        ])
    ]
}

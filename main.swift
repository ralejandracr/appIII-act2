import Foundation

// define el modelo de datos
struct Articulo {
    let nombre: String
    var cantidad: Int
}

// variables para el inventario
var inventario: [Articulo] = []
var continuar = true

// funciones principales del sistema
func registrarArticulo() {
    print("\n--- Registrar Nuevo Artículo ---")
    print("Ingrese el nombre del artículo:", terminator: " ")
    if let nombre = readLine(), !nombre.isEmpty {
        print("Ingrese la cantidad inicial:", terminator: " ")
        if let cantidadString = readLine(), let cantidad = Int(cantidadString) {
            let nuevoArticulo = Articulo(nombre: nombre, cantidad: cantidad)
            inventario.append(nuevoArticulo)
            print("✅ Artículo registrado con éxito.")
        } else {
            print("❌ Cantidad no válida.")
        }
    }
}

func verListaArticulos() {
    print("\n--- Lista Completa de Artículos ---")
    if inventario.isEmpty {
        print("El inventario está vacío.")
    } else {
        for (index, articulo) in inventario.enumerated() {
            print("\(index + 1). \(articulo.nombre)")
        }
    }
}

func consultarExistencias() {
    print("\n--- Existencias en Inventario ---")
    if inventario.isEmpty {
        print("No hay artículos registrados.")
    } else {
        print(String(format: "%-20s | %-10s", "Nombre", "Cantidad"))
        print("------------------------------------------")
        for articulo in inventario {
            print(String(format: "%-20s | %-10d", articulo.nombre, articulo.cantidad))
        }
    }
}

// el menú principal y la lógica de cada ejecución
while continuar {
    print("\n--- SISTEMA DE INVENTARIO ---")
    print("1. Registrar un artículo")
    print("2. Ver la lista de artículos")
    print("3. Consultar los artículos en existencia")
    print("4. Salir")
    print("Seleccione una opción:", terminator: " ")

    if let opcion = readLine() {
        switch opcion {
        case "1":
            registrarArticulo()
        case "2":
            verListaArticulos()
        case "3":
            consultarExistencias()
        case "4":
            print("Saliendo del sistema...")
            continuar = false
        default:
            print("⚠️ Opción no válida, intente de nuevo.")
        }
    }
}

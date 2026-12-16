/// Estado de apertura de un centro.
enum EstadoCentro { abierto, cierraPronto, cerrado }

/// Artículo del stock de un centro (datos de muestra).
class Articulo {
  /// Nombre mostrado, p. ej. "Arroz · paquete de 1 kg".
  final String nombre;

  /// Unidades disponibles en el stock de muestra.
  final int unidades;

  const Articulo(this.nombre, this.unidades);
}

/// Centro o local de barrio (PB-01: modelo de datos).
class Centro {
  final int id;
  final String nombre;
  final String direccion;
  final String distancia;
  final EstadoCentro estado;

  /// Texto de horario, p. ej. "09:00–19:00" o "Abre mañana a las 10:00".
  final String horario;

  /// Resumen de categorías, p. ej. "Alimentos, higiene y hogar".
  final String categorias;
  final List<Articulo> articulos;

  /// Estado: si la persona usuaria tiene el centro guardado (se cambia con setState).
  bool guardado;

  Centro({
    required this.id,
    required this.nombre,
    required this.direccion,
    required this.distancia,
    required this.estado,
    required this.horario,
    required this.categorias,
    required this.articulos,
    this.guardado = true,
  });

  /// Un centro cuenta como "abierto" si está abierto o cierra pronto.
  bool get estaAbierto => estado != EstadoCentro.cerrado;

  /// Etiqueta corta del estado.
  String get estadoTexto {
    switch (estado) {
      case EstadoCentro.abierto:
        return 'Abierto';
      case EstadoCentro.cierraPronto:
        return 'Cierra pronto';
      case EstadoCentro.cerrado:
        return 'Cerrado';
    }
  }
}

/// Datos de muestra tomados del prototipo de Figma (barrio Olmo ficticio).
List<Centro> centrosDeMuestra() => [
      Centro(
        id: 1,
        nombre: 'La Despensa del Olmo',
        direccion: 'C. del Olmo, 12',
        distancia: '350 m',
        estado: EstadoCentro.abierto,
        horario: '09:00–19:00',
        categorias: 'Alimentos, higiene y hogar',
        articulos: const [
          Articulo('Arroz · paquete de 1 kg', 24),
          Articulo('Cuadernos A4', 3),
          Articulo('Jabón de manos · 500 ml', 0),
          Articulo('Cajas de cartón medianas', 12),
        ],
      ),
      Centro(
        id: 2,
        nombre: 'Punto Vecinal Norte',
        direccion: 'Av. Encuentros, 28',
        distancia: '650 m',
        estado: EstadoCentro.cierraPronto,
        horario: '09:00–10:00',
        categorias: 'Material escolar y ayuda',
        articulos: const [
          Articulo('Cuadernos A4', 10),
          Articulo('Lápices · pack de 12', 8),
        ],
      ),
      Centro(
        id: 3,
        nombre: 'Reutiliza Taller',
        direccion: 'C. de la Semilla, 8',
        distancia: '1,2 km',
        estado: EstadoCentro.cerrado,
        horario: 'Abre mañana a las 10:00',
        categorias: 'Herramientas y reparación',
        articulos: const [
          Articulo('Juego de destornilladores', 5),
          Articulo('Bicicleta para reparar', 1),
        ],
      ),
    ];

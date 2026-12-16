import 'centro.dart';

/// Tipo de solicitud: pedir un material o pedir ayuda.
enum TipoSolicitud { material, ayuda }

/// Solicitud enviada a un centro. La crea el formulario (Pantalla 4)
/// y se devuelve con Navigator.pop a la pantalla de listado.
class Solicitud {
  final TipoSolicitud tipo;
  final Centro centro;

  /// Solo si el tipo es material.
  final Articulo? articulo;
  final int cantidad;
  final String descripcion;

  /// Texto ya formateado, p. ej. "Hoy, 17:00–18:00".
  final String recogida;

  const Solicitud({
    required this.tipo,
    required this.centro,
    this.articulo,
    this.cantidad = 0,
    required this.descripcion,
    required this.recogida,
  });
}

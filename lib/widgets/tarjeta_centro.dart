import 'package:flutter/material.dart';
import '../main.dart';
import '../models/centro.dart';

/// Widget personalizado (PB-06): tarjeta de un centro con estado, horario,
/// categorías y botón de guardado (corazón).
class TarjetaCentro extends StatelessWidget {
  final Centro centro;
  final VoidCallback onTap;
  final VoidCallback onGuardar;

  const TarjetaCentro({
    super.key,
    required this.centro,
    required this.onTap,
    required this.onGuardar,
  });

  /// Colores de la etiqueta de estado (semánticos: éxito, aviso, error).
  (Color, Color) _coloresEstado() {
    switch (centro.estado) {
      case EstadoCentro.abierto:
        return (const Color(0xFFD7F0E0), CercaApp.verdeOscuro);
      case EstadoCentro.cierraPronto:
        return (const Color(0xFFFFE9C7), const Color(0xFF8A5A00));
      case EstadoCentro.cerrado:
        return (const Color(0xFFFADBD8), const Color(0xFF9B2C23));
    }
  }

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final (fondo, texto) = _coloresEstado();
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(centro.nombre, style: tema.textTheme.titleMedium),
                  ),
                  IconButton(
                    visualDensity: VisualDensity.compact,
                    tooltip: centro.guardado ? 'Quitar de guardados' : 'Guardar',
                    icon: Icon(
                      centro.guardado ? Icons.favorite : Icons.favorite_border,
                      color: CercaApp.verdeOscuro,
                    ),
                    onPressed: onGuardar,
                  ),
                ],
              ),
              Row(
                children: [
                  const Icon(Icons.location_on_outlined, size: 14),
                  const SizedBox(width: 4),
                  Text('${centro.direccion} · ${centro.distancia}',
                      style: tema.textTheme.bodySmall),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                    decoration: BoxDecoration(
                        color: fondo, borderRadius: BorderRadius.circular(10)),
                    child: Text(centro.estadoTexto,
                        style: TextStyle(
                            fontSize: 11, fontWeight: FontWeight.w700, color: texto)),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(centro.horario, style: tema.textTheme.bodySmall),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                '${centro.categorias} · ${centro.articulos.length} artículos',
                style: tema.textTheme.bodySmall,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

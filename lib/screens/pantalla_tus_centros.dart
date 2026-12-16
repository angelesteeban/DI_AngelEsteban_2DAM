import 'package:flutter/material.dart';
import '../main.dart';
import '../models/centro.dart';
import '../models/solicitud.dart';
import '../widgets/tarjeta_centro.dart';
import 'pantalla_nueva_solicitud.dart';

/// Pantalla 3: "Tus centros" (listado principal de la zona particular).
/// StatefulWidget: la lista de centros, el filtro, la búsqueda y las solicitudes
/// enviadas viven en el estado y se modifican con setState().
class PantallaTusCentros extends StatefulWidget {
  const PantallaTusCentros({super.key});

  @override
  State<PantallaTusCentros> createState() => _PantallaTusCentrosState();
}

class _PantallaTusCentrosState extends State<PantallaTusCentros> {
  /// Estado clave: lista de centros (datos de muestra).
  final List<Centro> _centros = centrosDeMuestra();

  /// Estado: solicitudes enviadas desde el formulario.
  final List<Solicitud> _solicitudes = [];

  /// Estado: filtro activo (false = Todos, true = solo abiertos).
  bool _soloAbiertos = false;

  /// Estado: texto del buscador.
  String _busqueda = '';

  /// Centros que cumplen el filtro y la búsqueda actuales.
  List<Centro> get _filtrados => _centros.where((c) {
        final coincide = c.nombre.toLowerCase().contains(_busqueda.toLowerCase());
        return coincide && (!_soloAbiertos || c.estaAbierto);
      }).toList();

  /// Guarda o quita un centro de guardados y avisa con un SnackBar.
  void _alternarGuardado(Centro centro) {
    setState(() => centro.guardado = !centro.guardado);
    _aviso(centro.guardado
        ? '${centro.nombre} guardado'
        : '${centro.nombre} quitado de guardados');
  }

  /// Abre el formulario (Pantalla 4) y recoge la solicitud que devuelve.
  Future<void> _nuevaSolicitud([Centro? centro]) async {
    final solicitud = await Navigator.push<Solicitud>(
      context,
      MaterialPageRoute(
        builder: (_) => PantallaNuevaSolicitud(centros: _centros, centroInicial: centro),
      ),
    );
    if (solicitud == null || !mounted) return; // se canceló
    setState(() => _solicitudes.add(solicitud));
    _aviso('Solicitud enviada a ${solicitud.centro.nombre}. Pendiente de confirmación.');
  }

  void _aviso(String texto) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(texto)));
  }

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final lista = _filtrados;
    final abiertos = _centros.where((c) => c.estaAbierto).length;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: CercaApp.fondo,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: Row(
          children: const [
            Icon(Icons.location_on_outlined, color: CercaApp.verdeOscuro),
            SizedBox(width: 6),
            Text('cerca •',
                style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    color: CercaApp.verdeOscuro)),
          ],
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 4),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
                color: CercaApp.verdeMenta, borderRadius: BorderRadius.circular(12)),
            child: const Text('PARTICULAR',
                style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: CercaApp.verdeOscuro)),
          ),
          IconButton(
            icon: const Icon(Icons.notifications_none, color: CercaApp.verdeOscuro),
            onPressed: () => _aviso('Notificaciones: próximamente'),
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Tus centros', style: tema.textTheme.headlineLarge),
                const SizedBox(height: 4),
                Text('Sus horarios, siempre a mano.', style: tema.textTheme.bodyMedium),
                const SizedBox(height: 14),
                // Widget de entrada: buscador
                TextField(
                  onChanged: (v) => setState(() => _busqueda = v),
                  decoration: const InputDecoration(
                    hintText: 'Buscar entre tus centros',
                    prefixIcon: Icon(Icons.search),
                  ),
                ),
                const SizedBox(height: 12),
                // Widget de entrada: filtros Todos / Abiertos
                Row(
                  children: [
                    ChoiceChip(
                      label: Text('Todos · ${_centros.length}'),
                      selected: !_soloAbiertos,
                      onSelected: (_) => setState(() => _soloAbiertos = false),
                    ),
                    const SizedBox(width: 8),
                    ChoiceChip(
                      label: Text('Abiertos · $abiertos'),
                      selected: _soloAbiertos,
                      onSelected: (_) => setState(() => _soloAbiertos = true),
                    ),
                  ],
                ),
                if (_solicitudes.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                        color: CercaApp.verdeMenta,
                        borderRadius: BorderRadius.circular(14)),
                    child: Row(
                      children: [
                        const Icon(Icons.mark_email_read_outlined, size: 20),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Solicitudes enviadas: ${_solicitudes.length} · '
                            'última a ${_solicitudes.last.centro.nombre}',
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: 12),
              ],
            ),
          ),
          // Widgets de salida: ListView.builder + Card (TarjetaCentro)
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 90),
              itemCount: lista.isEmpty ? 1 : lista.length + 1,
              itemBuilder: (context, i) {
                if (lista.isEmpty) {
                  return const Padding(
                    padding: EdgeInsets.all(32),
                    child: Center(child: Text('No hay centros que coincidan')),
                  );
                }
                if (i == lista.length) return _tarjetaAviso(tema);
                final centro = lista[i];
                return TarjetaCentro(
                  centro: centro,
                  onTap: () => _nuevaSolicitud(centro),
                  onGuardar: () => _alternarGuardado(centro),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: CercaApp.verdeOscuro,
        foregroundColor: Colors.white,
        onPressed: () => _nuevaSolicitud(),
        icon: const Icon(Icons.add),
        label: const Text('Pedir material o ayuda'),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: 2,
        onDestinationSelected: (i) {
          if (i != 2) _aviso('Esta sección estará disponible próximamente');
        },
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Inicio'),
          NavigationDestination(icon: Icon(Icons.map_outlined), label: 'Mapa'),
          NavigationDestination(icon: Icon(Icons.favorite_border), label: 'Guardados'),
          NavigationDestination(icon: Icon(Icons.chat_bubble_outline), label: 'Mensajes'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'Perfil'),
        ],
      ),
    );
  }

  /// Tarjeta final "Que no se te pase la hora".
  Widget _tarjetaAviso(ThemeData tema) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
          color: CercaApp.verdeMenta, borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Que no se te pase la hora', style: tema.textTheme.titleMedium),
          const SizedBox(height: 6),
          Text(
            'Te avisamos cuando uno de tus centros guardados está a punto de cerrar.',
            style: tema.textTheme.bodyMedium,
          ),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: () => _aviso('Descubrir centros: próximamente'),
            icon: const Icon(Icons.explore_outlined, size: 18),
            label: const Text('Descubrir más centros'),
          ),
        ],
      ),
    );
  }
}

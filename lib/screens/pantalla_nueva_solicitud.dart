import 'package:flutter/material.dart';
import '../main.dart';
import '../models/centro.dart';
import '../models/solicitud.dart';

/// Pantalla 4: "Nueva solicitud" (formulario de alta).
/// Widgets de entrada: SegmentedButton, DropdownButton (centro y artículo),
/// selector de cantidad, TextField (descripción) y DatePicker/TimePicker.
/// Al enviar, devuelve una [Solicitud] a la pantalla anterior con Navigator.pop.
class PantallaNuevaSolicitud extends StatefulWidget {
  /// Centros entre los que se puede elegir.
  final List<Centro> centros;

  /// Centro preseleccionado (opcional).
  final Centro? centroInicial;

  const PantallaNuevaSolicitud({super.key, required this.centros, this.centroInicial});

  @override
  State<PantallaNuevaSolicitud> createState() => _PantallaNuevaSolicitudState();
}

class _PantallaNuevaSolicitudState extends State<PantallaNuevaSolicitud> {
  // Estado del formulario
  TipoSolicitud _tipo = TipoSolicitud.material;
  late Centro _centro;
  Articulo? _articulo;
  int _cantidad = 1;
  DateTime _fecha = DateTime.now();
  TimeOfDay _hora = const TimeOfDay(hour: 17, minute: 0);
  final _descripcionCtrl = TextEditingController();

  static const _meses = [
    'ene.', 'feb.', 'mar.', 'abr.', 'may.', 'jun.',
    'jul.', 'ago.', 'sep.', 'oct.', 'nov.', 'dic.'
  ];

  @override
  void initState() {
    super.initState();
    _centro = widget.centroInicial ?? widget.centros.first;
    _articulo = _primerArticulo(_centro);
  }

  @override
  void dispose() {
    _descripcionCtrl.dispose();
    super.dispose();
  }

  /// Primer artículo con stock del centro (o el primero si todos están agotados).
  Articulo? _primerArticulo(Centro c) {
    if (c.articulos.isEmpty) return null;
    return c.articulos.firstWhere((a) => a.unidades > 0, orElse: () => c.articulos.first);
  }

  /// Formatea una hora como HH:MM.
  String _hhmm(TimeOfDay t) =>
      '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';

  /// Texto de la recogida: "Hoy, 22 oct. · 17:00–18:00".
  String get _recogidaTexto {
    final ahora = DateTime.now();
    final esHoy = _fecha.year == ahora.year &&
        _fecha.month == ahora.month &&
        _fecha.day == ahora.day;
    final fin = TimeOfDay(hour: (_hora.hour + 1) % 24, minute: _hora.minute);
    return '${esHoy ? 'Hoy, ' : ''}${_fecha.day} ${_meses[_fecha.month - 1]} · '
        '${_hhmm(_hora)}–${_hhmm(fin)}';
  }

  /// Abre el selector de fecha y después el de hora.
  Future<void> _elegirRecogida() async {
    final fecha = await showDatePicker(
      context: context,
      initialDate: _fecha,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 60)),
    );
    if (fecha == null || !mounted) return;
    final hora = await showTimePicker(context: context, initialTime: _hora);
    if (hora == null) return;
    setState(() {
      _fecha = fecha;
      _hora = hora;
    });
  }

  /// Valida y devuelve la solicitud; si hay un problema, avisa con un SnackBar.
  void _enviar() {
    String? error;
    if (_descripcionCtrl.text.trim().isEmpty) {
      error = 'Cuéntale al centro qué necesitas en la descripción';
    } else if (_tipo == TipoSolicitud.material) {
      if (_articulo == null) {
        error = 'Este centro no tiene artículos publicados';
      } else if (_articulo!.unidades == 0) {
        error = '${_articulo!.nombre} está agotado';
      }
    }
    if (error != null) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(error)));
      return;
    }
    Navigator.pop(
      context,
      Solicitud(
        tipo: _tipo,
        centro: _centro,
        articulo: _tipo == TipoSolicitud.material ? _articulo : null,
        cantidad: _tipo == TipoSolicitud.material ? _cantidad : 0,
        descripcion: _descripcionCtrl.text.trim(),
        recogida: _recogidaTexto,
      ),
    );
  }

  /// Etiqueta de campo.
  Widget _etiqueta(String texto) => Padding(
        padding: const EdgeInsets.only(top: 16, bottom: 6),
        child: Text(texto,
            style: Theme.of(context)
                .textTheme
                .bodySmall
                ?.copyWith(fontWeight: FontWeight.w600)),
      );

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final esMaterial = _tipo == TipoSolicitud.material;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: CercaApp.fondo,
        elevation: 0,
        leading: const BackButton(),
        title: const Text('Nueva solicitud', style: TextStyle(fontSize: 14)),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('¿Qué necesitas?', style: tema.textTheme.headlineLarge),
              const SizedBox(height: 8),
              Text('Cuéntaselo al centro. Recibirás su respuesta en Mensajes.',
                  style: tema.textTheme.bodyMedium),
              const SizedBox(height: 16),
              // Entrada 1: SegmentedButton
              SizedBox(
                width: double.infinity,
                child: SegmentedButton<TipoSolicitud>(
                  showSelectedIcon: false,
                  segments: const [
                    ButtonSegment(value: TipoSolicitud.material, label: Text('Material')),
                    ButtonSegment(value: TipoSolicitud.ayuda, label: Text('Ayuda')),
                  ],
                  selected: {_tipo},
                  onSelectionChanged: (s) => setState(() => _tipo = s.first),
                ),
              ),
              _etiqueta('Centro destinatario'),
              // Entrada 2: DropdownButton de centros
              DropdownButtonFormField<Centro>(
                value: _centro,
                isExpanded: true,
                items: widget.centros
                    .map((c) => DropdownMenuItem(value: c, child: Text(c.nombre)))
                    .toList(),
                onChanged: (c) {
                  if (c == null) return;
                  setState(() {
                    _centro = c;
                    _articulo = _primerArticulo(c);
                    _cantidad = 1;
                  });
                },
              ),
              if (esMaterial) ...[
                _etiqueta('Artículo'),
                DropdownButtonFormField<Articulo>(
                  value: _articulo,
                  isExpanded: true,
                  items: _centro.articulos
                      .map((a) => DropdownMenuItem(value: a, child: Text(a.nombre)))
                      .toList(),
                  onChanged: (a) => setState(() {
                    _articulo = a;
                    _cantidad = 1;
                  }),
                ),
                _etiqueta('Cantidad'),
                // Entrada 3: selector de cantidad (- / +)
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        '${_articulo?.unidades ?? 0} uds. en el stock de muestra',
                        style: tema.textTheme.bodySmall,
                      ),
                    ),
                    IconButton.outlined(
                      icon: const Icon(Icons.remove),
                      onPressed:
                          _cantidad > 1 ? () => setState(() => _cantidad--) : null,
                    ),
                    SizedBox(
                      width: 40,
                      child: Text('$_cantidad',
                          textAlign: TextAlign.center,
                          style: tema.textTheme.titleMedium),
                    ),
                    IconButton.outlined(
                      icon: const Icon(Icons.add),
                      onPressed: _cantidad < (_articulo?.unidades ?? 0)
                          ? () => setState(() => _cantidad++)
                          : null,
                    ),
                  ],
                ),
              ],
              _etiqueta('Descripción'),
              // Entrada 4: TextField multilínea
              TextField(
                controller: _descripcionCtrl,
                maxLines: 3,
                decoration: InputDecoration(
                  hintText: esMaterial
                      ? 'Hola, necesitaría... Puedo pasar esta tarde.'
                      : 'Describe qué ayuda necesitas',
                ),
              ),
              _etiqueta('Recogida preferida'),
              // Entrada 5: DatePicker + TimePicker
              InkWell(
                borderRadius: BorderRadius.circular(14),
                onTap: _elegirRecogida,
                child: InputDecorator(
                  decoration: const InputDecoration(
                      suffixIcon: Icon(Icons.calendar_today_outlined, size: 18)),
                  child: Text(_recogidaTexto),
                ),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                    color: CercaApp.verdeMenta, borderRadius: BorderRadius.circular(14)),
                child: Row(
                  children: [
                    const Icon(Icons.info_outline, size: 18),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        '¿Necesitas apoyo en lugar de un artículo? Elige «Ayuda» y describe qué necesitas.',
                        style: tema.textTheme.bodySmall,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              FilledButton.icon(
                onPressed: _enviar,
                icon: const Icon(Icons.send, size: 18),
                label: const Text('Enviar solicitud'),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  const Icon(Icons.info_outline, size: 14),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      'No reserva existencias. El centro debe confirmar la solicitud.',
                      style: tema.textTheme.bodySmall,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

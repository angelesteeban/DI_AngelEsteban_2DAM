import 'package:flutter/material.dart';
import '../main.dart';
import 'pantalla_tus_centros.dart';

/// Pantalla 2: "Acceso · Iniciar sesión particular".
/// StatefulWidget: el selector de perfil, la visibilidad de la contraseña y
/// los avisos se gestionan con setState().
class PantallaLoginParticular extends StatefulWidget {
  const PantallaLoginParticular({super.key});

  @override
  State<PantallaLoginParticular> createState() => _PantallaLoginParticularState();
}

class _PantallaLoginParticularState extends State<PantallaLoginParticular> {
  /// Controladores de los campos de texto (widgets de entrada).
  final _usuarioCtrl = TextEditingController(text: 'lucia.muestra');
  final _passCtrl = TextEditingController(text: 'password1234');

  /// Estado: perfil elegido en el selector Particular / Empresa.
  String _perfil = 'particular';

  /// Estado: si la contraseña se oculta o se muestra.
  bool _ocultarPass = true;

  @override
  void dispose() {
    _usuarioCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  /// Valida los campos y, si son correctos, entra en la zona de particular.
  /// Si falta algo, avisa con un SnackBar (widget de salida).
  void _iniciarSesion() {
    final vacios = _usuarioCtrl.text.trim().isEmpty || _passCtrl.text.isEmpty;
    if (vacios) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(const SnackBar(content: Text('Rellena usuario y contraseña')));
      return;
    }
    if (_perfil == 'particular') {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const PantallaTusCentros()),
      );
    } else {
      // TODO: conectar aquí la pantalla de inicio de empresa (la desarrolla tu compañera).
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(const SnackBar(content: Text('Acceso de empresa: próximamente')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: CercaApp.fondo,
        elevation: 0,
        leading: const BackButton(),
        title: const Text('Iniciar sesión', style: TextStyle(fontSize: 14)),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Qué bien tenerte cerca', style: tema.textTheme.headlineLarge),
              const SizedBox(height: 10),
              Text(
                'Entra para ver tus centros, consultar existencias y hablar con tu comunidad.',
                style: tema.textTheme.bodyMedium,
              ),
              const SizedBox(height: 20),
              // Selector Particular / Empresa (widget de entrada)
              SizedBox(
                width: double.infinity,
                child: SegmentedButton<String>(
                  showSelectedIcon: false,
                  segments: const [
                    ButtonSegment(value: 'particular', label: Text('Particular')),
                    ButtonSegment(value: 'empresa', label: Text('Empresa')),
                  ],
                  selected: {_perfil},
                  onSelectionChanged: (s) => setState(() => _perfil = s.first),
                ),
              ),
              const SizedBox(height: 16),
              // Banner informativo dependiente del perfil elegido
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                    color: CercaApp.verdeMenta, borderRadius: BorderRadius.circular(14)),
                child: Row(
                  children: [
                    Icon(_perfil == 'particular'
                        ? Icons.person_outline
                        : Icons.storefront_outlined),
                    const SizedBox(width: 10),
                    Text(
                      _perfil == 'particular'
                          ? 'Inicias sesión como particular'
                          : 'Inicias sesión como empresa',
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Text('Correo o nombre de usuario',
                  style: tema.textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600)),
              const SizedBox(height: 6),
              TextField(
                controller: _usuarioCtrl,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(suffixIcon: Icon(Icons.person_outline)),
              ),
              const SizedBox(height: 16),
              Text('Contraseña',
                  style: tema.textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600)),
              const SizedBox(height: 6),
              TextField(
                controller: _passCtrl,
                obscureText: _ocultarPass,
                decoration: InputDecoration(
                  suffixIcon: IconButton(
                    icon: Icon(_ocultarPass
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined),
                    onPressed: () => setState(() => _ocultarPass = !_ocultarPass),
                  ),
                ),
              ),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {},
                  child: const Text('¿Has olvidado tu contraseña?',
                      style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: CercaApp.verdeOscuro)),
                ),
              ),
              const SizedBox(height: 4),
              FilledButton.icon(
                onPressed: _iniciarSesion,
                icon: const Icon(Icons.arrow_forward, size: 18),
                label: const Text('Iniciar sesión'),
              ),
              const SizedBox(height: 14),
              Center(child: Text('¿Aún no tienes cuenta?', style: tema.textTheme.bodyMedium)),
              const SizedBox(height: 10),
              FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: CercaApp.verdeMenta,
                  foregroundColor: CercaApp.verdeOscuro,
                ),
                onPressed: () {},
                child: const Text('Crear una cuenta'),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  const Icon(Icons.info_outline, size: 14),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      'Tu contraseña y tus datos no se comparten con los centros.',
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

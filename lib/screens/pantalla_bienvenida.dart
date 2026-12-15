import 'package:flutter/material.dart';
import '../main.dart';
import '../widgets/opcion_acceso.dart';
import 'pantalla_login_particular.dart';

/// Pantalla 1: "Acceso · Bienvenida".
/// Muestra logo, título, descripción, mapa ilustrativo y las opciones de entrada.
class PantallaBienvenida extends StatelessWidget {
  const PantallaBienvenida({super.key});

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Cabecera: logo "cerca" + chip BIENVENIDA
              Row(
                children: [
                  const Icon(Icons.location_on_outlined, color: CercaApp.verdeOscuro),
                  const SizedBox(width: 6),
                  const Text('cerca •',
                      style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.w700,
                          color: CercaApp.verdeOscuro)),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                        color: CercaApp.verdeMenta,
                        borderRadius: BorderRadius.circular(12)),
                    child: const Text('BIENVENIDA',
                        style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            color: CercaApp.verdeOscuro)),
                  ),
                ],
              ),
              const SizedBox(height: 28),
              Text('Lo que necesitas,\nmás cerca.', style: tema.textTheme.headlineLarge),
              const SizedBox(height: 12),
              Text(
                'Materiales, centros y manos dispuestas a ayudar. '
                'Descubre lo que tu barrio puede compartir.',
                style: tema.textTheme.bodyMedium,
              ),
              const SizedBox(height: 20),
              // Mapa ilustrativo: sustituir por Image.asset('assets/mapa.png') exportado de Figma.
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Container(
                  height: 190,
                  width: double.infinity,
                  color: const Color(0xFFE9EDE4),
                  child: Stack(
                    alignment: Alignment.center,
                    children: const [
                      Positioned(
                          left: 24, top: 24, child: Icon(Icons.inventory_2_outlined)),
                      Icon(Icons.store, size: 36, color: CercaApp.verdeOscuro),
                      Positioned(
                          right: 24, bottom: 56, child: Icon(Icons.volunteer_activism)),
                      Positioned(
                          left: 10,
                          bottom: 8,
                          child: Text('100 m · Mapa ilustrativo',
                              style: TextStyle(fontSize: 10))),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Text('¿Cómo quieres entrar?', style: tema.textTheme.titleMedium),
              const SizedBox(height: 12),
              OpcionAcceso(
                icono: Icons.person_outline,
                titulo: 'Soy particular',
                subtitulo: 'Busco materiales o necesito ayuda',
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const PantallaLoginParticular()),
                ),
              ),
              const SizedBox(height: 12),
              OpcionAcceso(
                icono: Icons.storefront_outlined,
                titulo: 'Soy empresa o centro',
                subtitulo: 'Comparto existencias e información',
                // Pantalla fuera del alcance de estas dos: aviso provisional.
                onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Acceso de empresa: próximamente')),
                ),
              ),
              const SizedBox(height: 16),
              Center(
                child: TextButton(
                  onPressed: () {},
                  child: const Text('¿No tienes cuenta? Crea una aquí',
                      style: TextStyle(
                          color: CercaApp.verdeOscuro, fontWeight: FontWeight.w700)),
                ),
              ),
              Row(
                children: [
                  const Icon(Icons.info_outline, size: 14),
                  const SizedBox(width: 6),
                  Text('Explora esta demo con centros y datos ficticios.',
                      style: tema.textTheme.bodySmall),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

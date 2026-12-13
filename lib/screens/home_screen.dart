
import 'package:flutter/material.dart';
import 'admin_screen.dart';
import 'cliente_screen.dart';

class HomeScreen extends StatelessWidget {
  final Function(bool) onThemeChanged;
  final bool modoOscuro;

  const HomeScreen({
    super.key,
    required this.onThemeChanged,
    required this.modoOscuro,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Parking App'),
        actions: [
          IconButton(
            icon: Icon(
              modoOscuro ? Icons.dark_mode : Icons.light_mode,
            ),
            onPressed: () {
              onThemeChanged(!modoOscuro);
            },
            tooltip: 'Cambiar tema',
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.local_parking,
              size: 80,
              color: Color(0xFF1565C0),
            ),
            const SizedBox(height: 16),

            Text(
              '¿Quién eres?',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Elige tu perfil para continuar',
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: 250,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.admin_panel_settings),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const AdminScreen(),
                    ),
                  );
                },
                label: const Text('SOY ADMINISTRADOR'),
              ),
            ),

            const SizedBox(height: 12),

            SizedBox(
              width: 250,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFF6D00),
                ),
                icon: const Icon(Icons.person),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const ClienteScreen(),
                    ),
                  );
                },
                label: const Text('SOY CLIENTE'),
              ),
            ),

            const SizedBox(height: 25),

            Text(
              modoOscuro ? 'Modo oscuro activado' : 'Modo claro activado',
            ),
          ],
        ),
      ),
    );
  }
}

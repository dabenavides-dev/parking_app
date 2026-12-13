import 'package:flutter/material.dart';
import 'qr_screen.dart';

class PagoScreen extends StatelessWidget {
  final String placa;
  final double total;
  const PagoScreen({super.key, required this.placa, required this.total});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pagar')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text('Placa: $placa', style: const TextStyle(fontSize: 20)),
            Text('Total: \$$total', style: const TextStyle(fontSize: 20)),
            const SizedBox(height: 20),
            const Text('¿Cómo quieres pagar?'),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                // Pago con tarjeta -> va al QR con 10 minutos
                Navigator.push(context, MaterialPageRoute(builder: (_) => QrScreen(placa: placa)));
              },
              child: const Text('Pagar con Tarjeta'),
            ),
            ElevatedButton(
              onPressed: () {
                // Pago en caja -> también genera QR, el cajero lo valida
                Navigator.push(context, MaterialPageRoute(builder: (_) => QrScreen(placa: placa)));
              },
              child: const Text('Pagar en Caja'),
            ),
          ],
        ),
      ),
    );
  }
}
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

//aportación de Walter Mosquera
class QrScreen extends StatefulWidget {
  final String placa;

  const QrScreen({
    super.key,
    required this.placa,
  });

  @override
  State<QrScreen> createState() => _QrScreenState();
}

class _QrScreenState extends State<QrScreen> {
  int _segundos = 600; // 10 minutos
  Timer? _timer;

  @override
  void initState() {
    super.initState();

    // Contador regresivo de 10 minutos
    _timer = Timer.periodic(
      const Duration(seconds: 1),
      (timer) {
        if (_segundos > 0) {
          setState(() {
            _segundos--;
          });
        } else {
          timer.cancel();
        }
      },
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final int minutos = _segundos ~/ 60;
    final int segundos = _segundos % 60;

    final bool qrActivo = _segundos > 0;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tu QR para salir'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Placa: ${widget.placa}',
              style: const TextStyle(fontSize: 20),
            ),

            const SizedBox(height: 20),

            if (qrActivo) ...[
              // QR con fondo blanco permanente.
              // Compatible con modo claro y oscuro.
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.15),
                      blurRadius: 8,
                      spreadRadius: 1,
                    ),
                  ],
                ),
                child: QrImageView(
                  data: widget.placa,
                  size: 200,
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.black,
                  gapless: true,
                ),
              ),

              const SizedBox(height: 25),

              Text(
                'Te quedan $minutos:${segundos.toString().padLeft(2, '0')} para salir',
                style: const TextStyle(
                  fontSize: 18,
                  color: Colors.green,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              const Text(
                'Muestra este QR en la salida',
                style: TextStyle(fontSize: 15),
              ),
            ] else ...[
              const Icon(
                Icons.timer_off,
                color: Colors.red,
                size: 65,
              ),

              const SizedBox(height: 15),

              const Text(
                'QR VENCIDO',
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                'Debes generar un nuevo código QR',
                style: TextStyle(fontSize: 16),
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text('Volver a pagar'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

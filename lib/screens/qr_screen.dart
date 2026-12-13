import 'dart:async';

import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

class QrScreen extends StatefulWidget {
  final String placa;

  const QrScreen({super.key, required this.placa});

  @override
  State<QrScreen> createState() => _QrScreenState();
}

class _QrScreenState extends State<QrScreen> {
  int _segundos = 600;
  Timer? _timer;

  @override
  void initState() {
    super.initState();

    // Contador de 10 minutos
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_segundos > 0) {
        setState(() {
          _segundos--;
        });
      } else {
        timer.cancel();
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    int minutos = _segundos ~/ 60;
    int segundos = _segundos % 60;

    return Scaffold(
      appBar: AppBar(title: const Text('Tu QR para salir')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Placa: ${widget.placa}',
              style: const TextStyle(fontSize: 20),
            ),

            const SizedBox(height: 20),

            // Mostrar QR mientras esté activo
            //comprobé que todas las funcionalidades trabajan 
            //correctamente. Sin embargo, encontré un detalle visual 
            //cuando el dispositivo tiene activado el modo oscuro:
            //el código QR no se distingue correctamente porque no tiene
            // un fondo blanco que contraste con el tema oscuro.
            
        
            if (_segundos > 0) ...[
              
Container(
  padding: const EdgeInsets.all(12),
  decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(12),
    boxShadow: [
      BoxShadow(
        color: Colors.black26,
        blurRadius: 8,
        offset: Offset(0, 3),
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


              const SizedBox(height: 20),

              Text(
                'Te quedan $minutos:${segundos.toString().padLeft(2, '0')} para salir',
                style: const TextStyle(fontSize: 18, color: Colors.green),
              ),

              const SizedBox(height: 10),

              const Text('Muestra este QR en la salida'),
            ] else ...[
              // Mensaje cuando vence el QR
              const Icon(Icons.timer_off, size: 70, color: Colors.red),

              const SizedBox(height: 15),

              const Text(
                'QR VENCIDO',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.red,
                ),
              ),

              const SizedBox(height: 10),

              const Text('Debes generar un nuevo código QR'),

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

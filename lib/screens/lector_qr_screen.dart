
import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class LectorQrScreen extends StatefulWidget {
  const LectorQrScreen({super.key});

  @override
  State<LectorQrScreen> createState() => _LectorQrScreenState();
}

class _LectorQrScreenState extends State<LectorQrScreen> {
  bool _codigoLeido = false;

  void _leerCodigo(BarcodeCapture captura) {
    if (_codigoLeido) return;

    final codigos = captura.barcodes;

    if (codigos.isEmpty) return;

    final valor = codigos.first.rawValue;

    if (valor == null || valor.isEmpty) return;

    _codigoLeido = true;

    Navigator.pop(context, valor);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Escanear código QR'),
      ),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(20),
            child: Text(
              'Coloca el código QR frente a la cámara',
              style: TextStyle(fontSize: 18),
              textAlign: TextAlign.center,
            ),
          ),

          Expanded(
            child: MobileScanner(
              onDetect: _leerCodigo,
            ),
          ),

          const Padding(
            padding: EdgeInsets.all(20),
            child: Text(
              'El código se leerá automáticamente',
            ),
          ),
        ],
      ),
    );
  }
}

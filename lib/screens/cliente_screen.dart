
import 'package:flutter/material.dart';
import '../models/vehiculo.dart';
import '../services/hora_service.dart';
import '../services/storage_service.dart';
import 'pago_screen.dart';

class ClienteScreen extends StatefulWidget {
  const ClienteScreen({super.key});

  @override
  State<ClienteScreen> createState() => _ClienteScreenState();
}

class _ClienteScreenState extends State<ClienteScreen> {
  final _placaController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  final _storage = StorageService();
  final _horaService = HoraService();

  Vehiculo? _miVehiculo;

  double _total = 0;
  int _horasCobrar = 0;
  String _tiempoTexto = '';

  bool _buscando = false;

  // Tarifa: $1.50 primera hora + $1.00 cada hora adicional
  double _calcularPrecio(int horas) {
    if (horas <= 1) return 1.50;
    return 1.50 + (horas - 1) * 1.00;
  }

  // Calcular las horas de estacionamiento
  int _calcularHoras(String entrada, String salida) {
    int aMinutos(String h) {
      var partes = h.split(':');
      return int.parse(partes[0]) * 60 +
          int.parse(partes[1]);
    }

    int minutosEntrada = aMinutos(entrada);
    int minutosSalida = aMinutos(salida);

    int diferencia = minutosSalida - minutosEntrada;

    if (diferencia < 0) diferencia += 1440;
    if (diferencia <= 0) diferencia = 1;

    int horas = (diferencia / 60).ceil();

    if (horas < 1) horas = 1;

    return horas;
  }

  // Buscar vehículo y consultar hora oficial
  Future<void> _buscar() async {
    if (!_formKey.currentState!.validate()) return;

    if (_buscando) return;

    setState(() {
      _buscando = true;
      _miVehiculo = null;
      _total = 0;
      _tiempoTexto = '';
    });

    try {
      final placa = _placaController.text.trim().toUpperCase();

      // Consultar vehículos guardados
      List<Vehiculo> todos =
          await _storage.leerVehiculos();

      final encontrado = todos
          .where((v) => v.placa == placa)
          .toList();

      if (!mounted) return;

      if (encontrado.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Placa no encontrada'),
          ),
        );
        return;
      }

      // Consultar hora oficial mediante API
      final horaActual =
          await _horaService.obtenerHoraOficial();

      if (!mounted) return;

      _miVehiculo = encontrado.first;

      _horasCobrar = _calcularHoras(
        _miVehiculo!.horaEntrada,
        horaActual.hora,
      );

      _total = _calcularPrecio(_horasCobrar);

      _tiempoTexto =
          'Llevas $_horasCobrar hora(s) - '
          'Entró: ${_miVehiculo!.horaEntrada} - '
          'Ahora: ${horaActual.hora}';

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Vehículo encontrado correctamente'),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text(
            'No se pudo consultar la hora. Revisa tu conexión.',
          ),
          duration: const Duration(seconds: 6),
          action: SnackBarAction(
            label: 'REINTENTAR',
            onPressed: () {
              _buscar();
            },
          ),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _buscando = false;
        });
      }
    }
  }

  @override
  void dispose() {
    _placaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cliente - Consultar'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // Campo para ingresar la placa
              TextFormField(
                controller: _placaController,
                validator: (v) {
                  if (v == null || v.isEmpty) {
                    return 'Escribe tu placa';
                  }

                  if (v.trim().length < 6) {
                    return 'Mínimo 6 caracteres';
                  }

                  return null;
                },
                decoration: const InputDecoration(
                  labelText: 'Tu placa',
                ),
              ),

              const SizedBox(height: 12),

              // Botón de búsqueda y carga
              ElevatedButton(
                onPressed: _buscando ? null : _buscar,
                child: _buscando
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Text('Buscar'),
              ),

              // Información del vehículo encontrado
              if (_miVehiculo != null) ...[
                const SizedBox(height: 20),

                Text(
                  'Placa: ${_miVehiculo!.placa}',
                ),

                Text(_tiempoTexto),

                const SizedBox(height: 10),

                Text(
                  'Total: \$${_total.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 12),

                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => PagoScreen(
                          placa: _miVehiculo!.placa,
                          total: _total,
                        ),
                      ),
                    );
                  },
                  child: const Text('Pagar'),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

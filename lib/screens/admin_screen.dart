
import 'package:flutter/material.dart';
import '../models/vehiculo.dart';
import '../services/hora_service.dart';
import '../services/storage_service.dart';
import 'lector_qr_screen.dart';

class AdminScreen extends StatefulWidget {
  const AdminScreen({super.key});

  @override
  State<AdminScreen> createState() => _AdminScreenState();
}

class _AdminScreenState extends State<AdminScreen> {
  final _pinController = TextEditingController();
  final _placaController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  bool _logueado = false;
  bool _consultandoHora = false;
  bool _escaneando = false;

  List<Vehiculo> _vehiculos = [];
  List<Vehiculo> _salidas = [];

  final _horaService = HoraService();
  final _storage = StorageService();

  @override
  void initState() {
    super.initState();
    _cargar();
  }

  // Cargar los vehículos guardados
  Future<void> _cargar() async {
    _vehiculos = await _storage.leerVehiculos();
    _salidas = await _storage.leerSalidas();

    if (!mounted) return;

    setState(() {});
  }

  // Validar la placa
  String? _validarPlaca(String? valor) {
    if (valor == null || valor.trim().isEmpty) {
      return 'Escribe la placa';
    }

    if (valor.trim().length < 6) {
      return 'La placa debe tener mínimo 6 caracteres';
    }

    return null;
  }

  // Registrar entrada del vehículo
  Future<void> _registrarEntrada() async {
    if (!_formKey.currentState!.validate()) return;

    if (_consultandoHora) return;

    setState(() {
      _consultandoHora = true;
    });

    try {
      final placa = _placaController.text.trim().toUpperCase();

      // Evitar registrar dos veces la misma placa
      final existe = _vehiculos.any(
        (v) => v.placa == placa,
      );

      if (existe) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Este vehículo ya está registrado'),
          ),
        );
        return;
      }

      final hora = await _horaService.obtenerHoraOficial();

      final vehiculo = Vehiculo(
        placa: placa,
        horaEntrada: hora.hora,
      );

      _vehiculos.add(vehiculo);

      await _storage.guardarVehiculos(_vehiculos);

      _placaController.clear();

      if (!mounted) return;

      setState(() {});

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Vehículo registrado correctamente'),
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
              _registrarEntrada();
            },
          ),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _consultandoHora = false;
        });
      }
    }
  }

  // Abrir el lector QR
  Future<void> _escanearQr() async {
    if (_escaneando) return;

    setState(() {
      _escaneando = true;
    });

    try {
      final resultado = await Navigator.push<String>(
        context,
        MaterialPageRoute(
          builder: (_) => const LectorQrScreen(),
        ),
      );

      if (!mounted) return;

      if (resultado == null || resultado.trim().isEmpty) {
        return;
      }

      final placa = resultado.trim().toUpperCase();

      // Buscar el vehículo dentro del estacionamiento
      final indice = _vehiculos.indexWhere(
        (v) => v.placa.toUpperCase() == placa,
      );

      if (indice == -1) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'El vehículo $placa no está registrado dentro del parking',
            ),
          ),
        );
        return;
      }

      // Solicitar confirmación antes de registrar la salida
      final confirmar = await showDialog<bool>(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: const Text('Confirmar salida'),
            content: Text(
              '¿Deseas registrar la salida del vehículo $placa?',
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context, false);
                },
                child: const Text('Cancelar'),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context, true);
                },
                child: const Text('Confirmar'),
              ),
            ],
          );
        },
      );

      if (!mounted) return;

      if (confirmar == true) {
        // Buscar nuevamente por si cambió la lista
        final nuevoIndice = _vehiculos.indexWhere(
          (v) => v.placa.toUpperCase() == placa,
        );

        if (nuevoIndice != -1) {
          await _registrarSalida(nuevoIndice);
        }
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('No se pudo abrir o utilizar el lector QR'),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _escaneando = false;
        });
      }
    }
  }

  // Registrar salida del vehículo
  Future<void> _registrarSalida(int index) async {
    if (index < 0 || index >= _vehiculos.length) return;

    final v = _vehiculos[index];

    _vehiculos.removeAt(index);
    _salidas.add(v);

    await _storage.guardarVehiculos(_vehiculos);
    await _storage.guardarSalidas(_salidas);

    if (!mounted) return;

    setState(() {});

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${v.placa} salió, buen viaje'),
      ),
    );
  }

  @override
  void dispose() {
    _pinController.dispose();
    _placaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Pantalla de acceso del administrador
    if (!_logueado) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Administrador'),
        ),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              TextField(
                controller: _pinController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'PIN',
                ),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  if (_pinController.text == '1234') {
                    setState(() {
                      _logueado = true;
                    });
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('PIN incorrecto'),
                      ),
                    );
                  }
                },
                child: const Text('Entrar'),
              ),
            ],
          ),
        ),
      );
    }

    // Pantalla principal del administrador
    return Scaffold(
      appBar: AppBar(
        title: const Text('Administrador - Entrada'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Form(
              key: _formKey,
              child: Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _placaController,
                      validator: _validarPlaca,
                      decoration: const InputDecoration(
                        labelText: 'Placa',
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),

                  ElevatedButton(
                    onPressed: _consultandoHora
                        ? null
                        : _registrarEntrada,
                    child: _consultandoHora
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : const Text('Registrar'),
                  ),
                ],
              ),
            ),
          ),

          // Botón para escanear el QR del cliente
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 8,
            ),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _escaneando ? null : _escanearQr,
                icon: const Icon(Icons.qr_code_scanner),
                label: Text(
                  _escaneando
                      ? 'Abriendo lector...'
                      : 'Escanear QR para salida',
                ),
              ),
            ),
          ),

          const Text(
            'Vehículos adentro:',
            style: TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: _vehiculos.length,
              itemBuilder: (context, index) {
                final v = _vehiculos[index];

                return ListTile(
                  title: Text(v.placa),
                  subtitle: Text(
                    'Entró: ${v.horaEntrada}',
                  ),
                  trailing: ElevatedButton(
                    onPressed: () => _registrarSalida(index),
                    child: const Text('Salir'),
                  ),
                );
              },
            ),
          ),

          const Divider(),

          Text(
            'Vehículos que salieron: ${_salidas.length}',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: _salidas.length,
              itemBuilder: (context, index) {
                final v = _salidas[index];

                return ListTile(
                  title: Text(v.placa),
                  subtitle: Text(
                    'Entró: ${v.horaEntrada} - Ya salió',
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

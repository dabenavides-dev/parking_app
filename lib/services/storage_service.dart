import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/vehiculo.dart';

// Guarda los vehículos en el celular, aunque cierres la app
class StorageService {
  // Guardar lista
  Future<void> guardarVehiculos(List<Vehiculo> lista) async {
    final prefs = await SharedPreferences.getInstance();
    // Convertimos cada vehículo a texto JSON
    List<String> textos = lista.map((v) => jsonEncode(v.toJson())).toList();
    await prefs.setStringList('vehiculos', textos);
  }

  // Leer lista
  Future<List<Vehiculo>> leerVehiculos() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> textos = prefs.getStringList('vehiculos') ?? [];
    return textos.map((t) => Vehiculo.fromJson(jsonDecode(t))).toList();
  }
  // Guardar los que ya salieron
  Future<void> guardarSalidas(List<Vehiculo> lista) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> textos = lista.map((v) => jsonEncode(v.toJson())).toList();
    await prefs.setStringList('salidas', textos);
  }

  Future<List<Vehiculo>> leerSalidas() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> textos = prefs.getStringList('salidas') ?? [];
    return textos.map((t) => Vehiculo.fromJson(jsonDecode(t))).toList();
  }
}
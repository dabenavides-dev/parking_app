// Modelo de un vehículo. Es como la ficha del carro.
class Vehiculo {
  String placa;
  String horaEntrada;
  bool pagado;

  Vehiculo({required this.placa, required this.horaEntrada, this.pagado = false});

  // Para guardar en el celular lo convertimos a Map
  Map<String, dynamic> toJson() {
    return {'placa': placa, 'horaEntrada': horaEntrada, 'pagado': pagado};
  }

  // Para leerlo de vuelta, lo convertimos de Map a Vehiculo
  factory Vehiculo.fromJson(Map<String, dynamic> json) {
    return Vehiculo(
      placa: json['placa'],
      horaEntrada: json['horaEntrada'],
      pagado: json['pagado'] ?? false,
    );
  }
}
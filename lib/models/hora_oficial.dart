// Modelo para la API de hora oficial
class HoraOficial {
  String hora; // ejemplo: "14:30:05"

  HoraOficial({required this.hora});

  // fromJson: convierte el JSON que viene de internet a un objeto
  factory HoraOficial.fromJson(Map<String, dynamic> json) {
    // La API devuelve "datetime": "2026-12-10T14:30:05..."
    String datetime = json['datetime'];
    // Nos quedamos solo con la hora
    String soloHora = datetime.substring(11, 19);
    return HoraOficial(hora: soloHora);
  }
}
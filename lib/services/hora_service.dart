
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/hora_oficial.dart';

class HoraService {
  Future<HoraOficial> obtenerHoraOficial() async {
    final url = Uri.parse(
  'https://worldtime.timezone.io/api/timezone/America/Guayaquil',
    );
    

    try {
      final respuesta = await http
          .get(url)
          .timeout(const Duration(seconds: 8));

      if (respuesta.statusCode == 200) {
        final datos = jsonDecode(respuesta.body);

        return HoraOficial.fromJson(datos);
      } else {
        throw Exception('No se pudo consultar la hora oficial');
      }
    } catch (e) {
      throw Exception(
        'Error al consultar la hora. Verifica tu conexión e intenta nuevamente.',
      );
    }
  }
}

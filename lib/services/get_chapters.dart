import 'dart:convert'; // Para convertir el JSON
import 'package:http/http.dart' as http; // Para hacer las peticiones
import '../models/simpson_chapters.dart'; // Asegúrate de importar tu modelo

class EpisodeService {
  // URL base para los endpoints de episodios (sin la parte de las imágenes)
  final String _baseUrl = "https://thesimpsonsapi.com/api/episodes";

  /// Obtiene una lista de episodios paginada.
  /// [page] es el número de página a solicitar (por defecto es 1).
  Future<List<Episode>> getEpisodes({int page = 1}) async {
    try {
      // 1. Construimos la URL con el parámetro de paginación
      // Ejemplo resultante: https://thesimpsonsapi.com/api/episodes?page=1
      final url = Uri.parse('$_baseUrl?page=$page');

      // 2. Hacemos la petición GET
      final response = await http.get(url);

      // 3. Verificamos si la respuesta fue exitosa (código 200)
      if (response.statusCode == 200) {
        // Decodificamos el cuerpo de la respuesta a un Mapa
        final Map<String, dynamic> jsonResponse = json.decode(response.body);

        // 4. EXTRAEMOS LA LISTA DE LA LLAVE 'results'
        // La API devuelve un objeto, y dentro de 'results' está la lista que nos interesa.
        final List<dynamic> episodesJson = jsonResponse['results'];

        // 5. Mapeamos cada objeto JSON a una instancia de nuestra clase Episode
        final List<Episode> episodes = episodesJson
            .map((item) => Episode.fromJson(item))
            .toList();

        return episodes;
      } else {
        // Si el servidor responde con error (ej: 404, 500)
        throw Exception('Error al cargar episodios: Código ${response.statusCode}');
      }
    } catch (e) {
      // Capturamos errores de conexión (ej: sin internet)
      throw Exception('Error de conexión: $e');
    }
  }
}
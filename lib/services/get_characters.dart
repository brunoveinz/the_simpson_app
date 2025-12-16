import 'dart:convert'; // Para convertir el String a JSON
import 'package:http/http.dart' as http; // Para hacer las peticiones
import 'package:the_simpson/models/simpson_character.dart'; // Importa tu archivo del modelo

class GetCharactersService {
  final String _baseUrl = "https://thesimpsonsapi.com/api/characters"; // URL actualizada

  Future<List<SimpsonCharacter>> getCharacters() async {
    try {
      final url = Uri.parse(_baseUrl);
      final response = await http.get(url);
      
      if (response.statusCode == 200) {
        
        // 1. Decodificamos el mapa completo (Root)
        final Map<String, dynamic> decodedJson = jsonDecode(response.body);

        // 2. Accedemos a la llave 'results' que es donde está la lista real
        final List<dynamic> resultsList = decodedJson['results'];

        // 3. Mapeamos esa lista
        return resultsList.map((item) => SimpsonCharacter.fromJson(item)).toList();
        
      } else {
        throw Exception("Error API: ${response.statusCode}");
      }
    } catch (e) {
      print(e);
      throw Exception("Error: $e");
    }
  }
}
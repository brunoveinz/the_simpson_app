class SimpsonLocation {
  final int id;
  final String name;
  final String imagePath;
  final String town;
  final String use;

  // *** NUEVO: Definimos la base para las imágenes como constante ***
  static const String _imageBaseUrl = "https://cdn.thesimpsonsapi.com/500";

  //CONSTRUCTOR
  SimpsonLocation({
    required this.id,
    required this.name,
    required this.imagePath,
    required this.town,
    required this.use,
  });


// METODO FACTORY PARA LIMPIAR DATOS 
factory SimpsonLocation.fromJson(Map<String, dynamic> json) {
    final String? rawPath = json['image_path'];
    return SimpsonLocation(
      id: json['id'] ?? 0,
      name: json['name'] ?? "Sin nombre",
      imagePath: (rawPath != null && rawPath.isNotEmpty)? "$_imageBaseUrl$rawPath": "",
      town: (json['town'] == null || json['town'].toString().isEmpty) ? "Ubicación desconocida" : json['town'],
      use: (json['use'] == null || json['use'].toString().isEmpty) ? "Uso no especificado" : json['use'],
    );
  }

}

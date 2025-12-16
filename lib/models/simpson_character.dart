class SimpsonCharacter {
  final int id;
  final int? age;
  final String birthdate;
  final String gender;
  final String name;
  final String occupation;
  final String portraitPath;
  final List<String> phrases;
  final String status;

  // *** NUEVO: Definimos la base para las imágenes como constante ***
  static const String _imageBaseUrl = "https://cdn.thesimpsonsapi.com/500";

  //constructor
  SimpsonCharacter({
    required this.id,
    required this.age,
    required this.birthdate,
    required this.gender,
    required this.name,
    required this.occupation,
    required this.portraitPath,
    required this.phrases,
    required this.status,
  });

  // Factory: El "Traductor" de JSON a Objeto
  factory SimpsonCharacter.fromJson(Map<String, dynamic> json) {
    final String? rawPath = json['portrait_path'];
    return SimpsonCharacter(
      // 1. Enteros: Si es null, ponemos 0
      id: json['id'] ?? 0,
      
      // 2. Edad: Este lo definimos como int? (nullable) antes, así que lo dejamos pasar
      age: json['age'], 
      
      // 3. Strings: AQUÍ ESTABA EL ERROR.
      // Usamos '??' para dar un valor por defecto si viene null
      birthdate: json['birthdate'] ?? "Desconocido",
      gender: json['gender'] ?? "Desconocido",
      name: json['name'] ?? "Sin nombre",
      occupation: json['occupation'] ?? "Sin ocupación",
      
      // OJO: Si la imagen es null, ponemos un String vacío ""
      portraitPath: (rawPath != null && rawPath.isNotEmpty)
                ? "$_imageBaseUrl$rawPath"
                : "",
            
      // 4. Listas: Protección máxima
      // Si la lista es null, devolvemos una lista vacía []
      phrases: (json['phrases'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList() ?? [],
          
      status: json['status'] ?? "Desconocido",
    );
  }
}

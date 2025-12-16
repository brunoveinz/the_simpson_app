class Episode {
  final int id;
  final String name;
  final String airDate;
  final String synopsis;
  final String imagePath; // Ahora esta variable tendrá la URL completa
  final int season;
  final int episodeNumber;

  // 1. Definimos la constante base aquí (o en un archivo de constantes globales)
  static const String _imageBaseUrl = "https://cdn.thesimpsonsapi.com/500";

  Episode({
    required this.id,
    required this.name,
    required this.airDate,
    required this.synopsis,
    required this.imagePath,
    required this.season,
    required this.episodeNumber,
  });

  factory Episode.fromJson(Map<String, dynamic> json) {
    return Episode(
      id: json['id'],
      name: json['name'],
      airDate: json['airdate'],
      synopsis: json['synopsis'],
      
      // 2. Aquí hacemos la concatenación mágica
      // El resultado será: "https://thesimpsonsapi.com/episode/1.webp"
      imagePath: "$_imageBaseUrl${json['image_path']}",
      
      season: json['season'],
      episodeNumber: json['episode_number'],
    );
  }
}
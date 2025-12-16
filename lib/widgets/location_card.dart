import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:the_simpson/models/simpson_location.dart';
class LocationCard extends StatelessWidget {
  final SimpsonLocation location;
  const LocationCard({super.key, required this.location});

  @override
  Widget build(BuildContext context) {
    // Quitamos el Container con width fijo y usamos un Container o Card flexible
    return Container(
      margin: const EdgeInsets.only(bottom: 20), // Margen abajo en vez de a la derecha
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.grey[900], // Un fondo sutil para la tarjeta
      ),
      clipBehavior: Clip.hardEdge, // Para que la imagen respete los bordes redondeados
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. IMAGEN (Ahora controlamos la altura aquí)
          SizedBox(
            height: 200, // Altura fija para la imagen
            width: double.infinity, // Ocupa todo el ancho
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.network(
                  location.imagePath,
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, loading) {
                    if (loading == null) return child;
                    return Container(color: Colors.grey[850]);
                  },
                  errorBuilder: (context, error, stack) => const Center(
                      child: Icon(Icons.broken_image, color: Colors.white54)),
                ),
                // Degradado opcional sobre la imagen
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Container(
                    height: 80,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.transparent, Colors.black.withOpacity(0.7)],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // 2. TEXTOS (Padding interno para que no toquen el borde)
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  location.name,
                  style: GoogleFonts.rockSalt(
                    color: Colors.yellow[500],
                    fontWeight: FontWeight.bold,
                    fontSize: 13, // Letra más grande
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  location.use,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
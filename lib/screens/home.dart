import 'package:flutter/material.dart';
import 'package:the_simpson/screens/chapters.dart';
import 'package:the_simpson/screens/locations.dart';
import 'package:the_simpson/widgets/principal_button.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:the_simpson/screens/characters.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.yellow[500],
      // 2. Body: El cuerpo de la pantalla
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center, // Centra verticalmente
          children: [
            // Título grande
            Text(
              'Los Simpson',
              style: GoogleFonts.rockSalt(
                fontSize: 40,
                color: Colors.black,
                letterSpacing: 2.0,
              ),
            ),

            const SizedBox(height: 50), // Espacio vacío para separar
            // Botones (usando nuestro método helper de abajo)
            PrincipalButton(
              texto: 'Personajes',
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const CharactersScreen(),
                  ),
                );
              },
            ),
            const SizedBox(height: 20),
            // falta funcion para ir a la pagina
            PrincipalButton(
              texto: 'Lugares',
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const LocationsScreen(),
                  ),
                );
              },
            ),
            const SizedBox(height: 20),
            // falta funcion para ir a la pagina
            PrincipalButton(texto: 'Capitulos', onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ChaptersScreen(), 
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}

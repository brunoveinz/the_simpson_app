import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:the_simpson/models/simpson_character.dart';

class CharacterDetailCard extends StatelessWidget {
  final SimpsonCharacter character;

  const CharacterDetailCard({
    super.key,
    required this.character,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. HEADER: NOMBRE Y ESTADO
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  character.name,
                  style: GoogleFonts.rockSalt(
                    color: Colors.yellow,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: character.status == 'Alive'
                      ? Colors.green.withOpacity(0.2)
                      : Colors.red.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: character.status == 'Alive'
                        ? Colors.green
                        : Colors.red,
                  ),
                ),
                child: Text(
                  character.status,
                  style: TextStyle(
                    color: character.status == 'Alive'
                        ? Colors.green
                        : Colors.red,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 5),
          
          // 2. OCUPACIÓN
          Text(
            character.occupation,
            style: GoogleFonts.poppins(
              color: Colors.grey,
              fontSize: 16,
              fontStyle: FontStyle.italic,
            ),
          ),

          const SizedBox(height: 20),

          // 3. GRID DE DATOS (Edad, Género, Cumpleaños)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildInfoColumn(
                "EDAD",
                character.age != null ? "${character.age}" : "?",
              ),
              _buildInfoColumn("GÉNERO", character.gender),
              _buildInfoColumn(
                "CUMPLEAÑOS",
                character.birthdate,
              ),
            ],
          ),

          const SizedBox(height: 20),
          const Divider(color: Colors.white24),
          const SizedBox(height: 10),

          // 4. FRASES CÉLEBRES
          Text(
            "Frases Célebres",
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),

          if (character.phrases.isNotEmpty)
            ...character.phrases.map(
              (phrase) => Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.format_quote,
                      color: Colors.yellow,
                      size: 16,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        phrase,
                        style: GoogleFonts.poppins(
                          color: Colors.grey[300],
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            )
          else
            const Text(
              "Sin frases registradas",
              style: TextStyle(color: Colors.grey),
            ),
        ],
      ),
    );
  }

  // Método auxiliar privado (solo vive dentro de esta clase ahora)
  Widget _buildInfoColumn(String title, String val) {
    return Column(
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Colors.grey,
            fontSize: 10,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          val,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
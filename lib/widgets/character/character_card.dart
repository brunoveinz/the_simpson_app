import 'package:flutter/material.dart';
import 'package:the_simpson/models/simpson_character.dart';
import 'package:google_fonts/google_fonts.dart';

class CharacterCard extends StatelessWidget {
  final SimpsonCharacter character;
  final ValueChanged<SimpsonCharacter> onCharacterSelected;
  final bool isSelected; // Opcional: Para resaltar si está seleccionado

  const CharacterCard({
    super.key,
    required this.character,
    required this.onCharacterSelected,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onCharacterSelected(character),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        width: 120,
        margin: const EdgeInsets.only(right: 12),
        decoration: BoxDecoration(
          // Si está seleccionado, le ponemos un borde amarillo sutil
          border: isSelected 
              ? Border.all(color: Colors.yellow, width: 2) 
              : null,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10), // Un poco menos que el borde
                child: character.portraitPath.isNotEmpty
                    ? Image.network(
                        character.portraitPath,
                        fit: BoxFit.cover,
                        width: double.infinity,
                        loadingBuilder: (context, child, loading) {
                          if (loading == null) return child;
                          return Container(color: Colors.grey[850]);
                        },
                        errorBuilder: (context, error, stack) => Container(
                          color: Colors.grey[800],
                          child: const Icon(Icons.person, color: Colors.white54),
                        ),
                      )
                    : Container(
                        color: Colors.grey[800],
                        child: const Icon(Icons.person, color: Colors.white54),
                      ),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              character.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                color: isSelected ? Colors.yellow : Colors.white,
                fontSize: 12,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
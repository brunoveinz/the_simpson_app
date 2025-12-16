import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:the_simpson/models/simpson_character.dart';
import 'package:the_simpson/services/get_characters.dart';
import 'package:the_simpson/widgets/character/character_card.dart'; // Asegúrate de importar tu Card
import 'package:the_simpson/widgets/character/detail_character_card.dart';

// 1. Cambiamos a StatefulWidget para manejar la selección
//PANTALLA
class CharactersScreen extends StatefulWidget {
  const CharactersScreen({super.key});

  @override
  State<CharactersScreen> createState() => _CharactersScreenState();
}

//LOGICA DE PANTALLA CON MOVIMIENTO
class _CharactersScreenState extends State<CharactersScreen> {
  final characterService = GetCharactersService();
  // 1. Creamos una variable para guardar el Future (la promesa de datos)
  late Future<List<SimpsonCharacter>> _charactersFuture;

  // Variable para guardar el personaje que el usuario tocó
  SimpsonCharacter? _selectedCharacter;

  @override
  void initState() {
    super.initState();
    // 2. Cargamos los datos SOLO UNA VEZ al iniciar la pantalla
    _charactersFuture = characterService.getCharacters();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // Fondo oscuro para resaltar las cards
      appBar: AppBar(
        title: Text(
          'Personajes',
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: FutureBuilder<List<SimpsonCharacter>>(
        future: _charactersFuture,
        builder: (context, snapshot) {
          // A. CARGANDO
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: Colors.yellow),
            );
          }
          // B. ERROR
          else if (snapshot.hasError) {
            return Center(
              child: Text(
                "Error: ${snapshot.error}",
                style: const TextStyle(color: Colors.white),
              ),
            );
          }
          // C. DATOS LISTOS
          else if (snapshot.hasData) {
            final characters = snapshot.data!;

            if (characters.isEmpty)
              return const Center(child: Text("No hay personajes"));

            // TRUCO: Si no han seleccionado nada (_selectedCharacter es null),
            // mostramos el primero de la lista por defecto.
            final displayCharacter = _selectedCharacter ?? characters.first;

            return Column(
              children: [
                // ---------------------------------------------
                // 1. ZONA SUPERIOR: CARRUSEL HORIZONTAL (30%)
                // ---------------------------------------------
                SizedBox(
                  height: 200, // Altura para las tarjetas
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: characters.length,
                    itemBuilder: (context, index) {
                      final char = characters[index];
                      return CharacterCard(
                        character: char,
                        // Verificamos si este es el personaje que se está mostrando abajo
                        isSelected: char.id == displayCharacter.id,
                        // Al hacer click, actualizamos el estado
                        onCharacterSelected: (selected) {
                          setState(() {
                            _selectedCharacter = selected;
                          });
                        },
                      );
                    },
                  ),
                ),

                const SizedBox(height: 20),

                // ---------------------------------------------
                // 2. ZONA INFERIOR: DETALLE DEL PERSONAJE (70%)
                // ---------------------------------------------
                Expanded(
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.grey[900],
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(30),
                        topRight: Radius.circular(30),
                      ),
                    ),
                    // Llamamos a la función que construye el detalle (definida abajo)
                    child: CharacterDetailCard(character: displayCharacter),
                  ),
                ),
              ],
            );
          }
          return const SizedBox();
        },
      ),
    );
  }
}

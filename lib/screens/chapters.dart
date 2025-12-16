import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/simpson_chapters.dart'; // Tu modelo
import '../services/get_chapters.dart'; // Tu servicio (asegúrate que el nombre del archivo coincida)

class ChaptersScreen extends StatefulWidget {
  const ChaptersScreen({super.key});

  @override
  State<ChaptersScreen> createState() => _ChaptersScreenState();
}

class _ChaptersScreenState extends State<ChaptersScreen> {
  // 1. Instanciamos el servicio
  final EpisodeService _episodeService = EpisodeService();
  
  // 2. Controladores de estado
  final ScrollController _scrollController = ScrollController();
  final List<Episode> _episodes = []; // Aquí se acumularán todos los caps
  int _currentPage = 1;
  bool _isLoading = false;
  bool _hasMore = true; // Para saber si la API ya no tiene más datos

  @override
  void initState() {
    super.initState();
    // Cargar la primera página al iniciar la pantalla
    _fetchEpisodes();

    // Escuchar el movimiento del scroll
    _scrollController.addListener(() {
      // Si llegamos al final (menos 200 pixeles de margen)
      if (_scrollController.position.pixels >= 
          _scrollController.position.maxScrollExtent - 200) {
        if (!_isLoading && _hasMore) {
          _fetchEpisodes(); // Cargar la siguiente página
        }
      }
    });
  }

  // Función asíncrona para pedir datos
  Future<void> _fetchEpisodes() async {
    if (_isLoading) return; // Evitar llamadas dobles

    setState(() {
      _isLoading = true;
    });

    try {
      final newEpisodes = await _episodeService.getEpisodes(page: _currentPage);
      
      setState(() {
        _currentPage++; // Preparar siguiente página
        _episodes.addAll(newEpisodes); // Agregar los nuevos a los que ya teníamos
        
        // Si la API devuelve menos de 20, es que se acabaron
        if (newEpisodes.length < 20) {
          _hasMore = false; 
        }
      });
    } catch (e) {
      // Mostrar error visualmente (opcional)
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error cargando episodios: $e')),
      );
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    _scrollController.dispose(); // Siempre limpiar controladores
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // Tu fondo negro
      appBar: AppBar(
        foregroundColor: Colors.yellow[300],
        backgroundColor: Colors.transparent,
        title: Text(
          'Capitulos',
          style: GoogleFonts.rockSalt(
            fontWeight: FontWeight.bold,
            color: Colors.white,
            fontSize: 20,
          ),
        ),
      ),
      body: _episodes.isEmpty && _isLoading
          ? const Center(child: CircularProgressIndicator(color: Colors.yellow))
          : ListView.builder(
              controller: _scrollController, // Conectamos el scroll controller
              itemCount: _episodes.length + (_hasMore ? 1 : 0), // +1 para el loader final
              itemBuilder: (context, index) {
                
                // Si llegamos al final de la lista renderizada, mostramos spinner
                if (index == _episodes.length) {
                  return const Padding(
                    padding: EdgeInsets.all(20.0),
                    child: Center(child: CircularProgressIndicator(color: Colors.yellow)),
                  );
                }

                final episode = _episodes[index];
                
                // Diseño de la tarjeta del episodio
                return Card(
                  color: Colors.grey[900], // Tarjeta oscura
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Imagen del episodio
                      ClipRRect(
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
                        child: Image.network(
                          episode.imagePath, // Usamos la variable con la ruta completa
                          width: double.infinity,
                          height: 180,
                          fit: BoxFit.cover,
                          errorBuilder: (ctx, err, stack) => Container(
                            height: 180,
                            color: Colors.grey[800],
                            child: const Icon(Icons.broken_image, color: Colors.white),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              episode.name,
                              style: GoogleFonts.lato( // Usé Lato para lectura, RockSalt es difícil de leer en textos largos
                                color: Colors.yellow[400],
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              "Temporada ${episode.season} - Episodio ${episode.episodeNumber}",
                              style: const TextStyle(color: Colors.white70, fontSize: 12),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              episode.synopsis,
                              maxLines: 3, // Solo mostrar 3 líneas
                              overflow: TextOverflow.ellipsis, // Poner "..." si es muy largo
                              style: const TextStyle(color: Colors.white60, fontSize: 14),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
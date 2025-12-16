import 'package:flutter/material.dart';
import 'package:the_simpson/models/simpson_location.dart';
import 'package:the_simpson/services/get_locations.dart';
import 'package:the_simpson/widgets/location_card.dart';
// ... imports ...

class LocationsScreen extends StatelessWidget {
  const LocationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final locationService = GetLocationsService();

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('Springfield', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        centerTitle: true, // Queda mejor centrado en vertical
      ),
      body: FutureBuilder<List<SimpsonLocation>>(
        future: locationService.getLocations(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator(color: Colors.yellow));
          } else if (snapshot.hasError) {
            return const Center(child: Text("Error", style: TextStyle(color: Colors.white)));
          } else if (snapshot.hasData) {
            final locations = snapshot.data!;

            // CAMBIO PRINCIPAL: ListView vertical normal
            return ListView.builder(
              padding: const EdgeInsets.all(16), // Espacio alrededor de toda la lista
              itemCount: locations.length,
              itemBuilder: (context, index) {
                final location = locations[index];
                return LocationCard(location: location);
              },
            );
          }
          return const SizedBox();
        },
      ),
    );
  }
}
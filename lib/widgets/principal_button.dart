import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// Ya no usamos _ (es pública)
// Ya no es una función, es una Clase Widget
class PrincipalButton extends StatelessWidget {
  // Definimos las variables que necesita el botón
  final String texto;
  final VoidCallback onPressed; // Tipo específico para funciones void ()

  const PrincipalButton({
    super.key,
    required this.texto,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    // Aquí va el mismo código que tenías en la función
    return SizedBox(
      width: 250,
      height: 60,
      child: ElevatedButton.icon(
        onPressed: onPressed, // Usamos la variable que recibimos
        label: Text(
          texto,
          style: GoogleFonts.rockSalt( // ¡Así de fácil!
              fontSize: 24,
              color: Colors.white,
            ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blue[600],
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          elevation: 5,
        ),
      ),
    );
  }
}
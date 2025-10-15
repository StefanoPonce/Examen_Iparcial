import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/clase.dart';

class ClaseItem extends StatelessWidget {
  final Clase clase;
  final VoidCallback onTap;

  const ClaseItem({required this.clase, required this.onTap, super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.orange.shade50,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        title: Text(
          clase.nombre,
          style: GoogleFonts.poppins(fontWeight: FontWeight.w500),
        ),
        subtitle: Text(
          "Profesor: ${clase.profesor}",
          style: GoogleFonts.poppins(fontSize: 13),
        ),
        trailing: Icon(Icons.arrow_forward_ios, color: const Color.fromARGB(255, 146, 103, 90)),
        onTap: onTap,
      ),
    );
  }
}

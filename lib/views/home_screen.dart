import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/clase.dart';
import '../widgets/clase_item.dart';
import 'clase_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  final String nombreEstudiante = "Stefano Ponce";
final String imagenPerfil =
      "https://ui-avatars.com/api/?name=Stefan+Pérez&background=FF8C00&color=ffffff&size=256&rounded=true";


  final List<Clase> clases = [
    Clase(nombre: "Trabajo educativo social", profesor: "Lic. Alba Guerra"),
    Clase(nombre: "Desarrollo de portales web II", profesor: "Ing. David Gomez"),
    Clase(nombre: "Programacion Movil II", profesor: "Ing. Ludwin Navarro"),
    Clase(nombre: "Gestion y estandares de la tecnologia", profesor: "Ing. Thania Aguilar"),
    Clase(nombre: "Calculo II", profesor: "Ing. Alejandro David"),
    Clase(nombre: "Gestion de la calidad total", profesor: "Lic. Paula Fuentes"),
        Clase(nombre: "Seminario de Hardware y Electricidad", profesor: "Ing. Cristam Diaz"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Mi Control Académico",
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            color: Colors.white,
            ),
          
        ),
        backgroundColor: const Color.fromARGB(255, 2, 38, 202),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 35,
                  backgroundImage: NetworkImage(imagenPerfil),
                ),
                const SizedBox(width: 16),
                Text(
                  nombreEstudiante,
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: clases.length,
                itemBuilder: (context, index) {
                  final clase = clases[index];
                  return ClaseItem(
                    clase: clase,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ClaseDetailScreen(clase: clase),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

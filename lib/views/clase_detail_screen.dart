import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/clase.dart';

class ClaseDetailScreen extends StatefulWidget {
  final Clase clase;

  const ClaseDetailScreen({required this.clase, super.key});

  @override
  State<ClaseDetailScreen> createState() => _ClaseDetailScreenState();
}

class _ClaseDetailScreenState extends State<ClaseDetailScreen> {
  final TextEditingController nota1Controller = TextEditingController();
  final TextEditingController nota2Controller = TextEditingController();
  final TextEditingController nota3Controller = TextEditingController();
  double promedio = 0.0;

  void calcularPromedio() {
    final notas = [
      double.tryParse(nota1Controller.text) ?? 0,
      double.tryParse(nota2Controller.text) ?? 0,
      double.tryParse(nota3Controller.text) ?? 0,
    ];
    setState(() {
      promedio = notas.reduce((a, b) => a + b) / notas.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.clase.nombre,
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w600,
              color: Colors.white
              )),
          backgroundColor: const Color.fromARGB(255, 2, 38, 202),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Profesor: ${widget.clase.profesor}",
                style: GoogleFonts.poppins(fontSize: 16)),
            const SizedBox(height: 20),
            Text("Ingrese las notas:", style: GoogleFonts.poppins(fontSize: 16)),
            const SizedBox(height: 10),
            TextField(
              controller: nota1Controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Nota 1"),
            ),
            TextField(
              controller: nota2Controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Nota 2"),
            ),
            TextField(
              controller: nota3Controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Nota 3"),
            ),
            const SizedBox(height: 20),
            Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepOrangeAccent),
                onPressed: calcularPromedio,
                child: Text("Calcular Promedio",
                    style: GoogleFonts.poppins(color: Colors.white)),
              ),
            ),
            const SizedBox(height: 20),
            Center(
              child: Text(
                "Promedio final: ${promedio.toStringAsFixed(2)}",
                style: GoogleFonts.poppins(
                    fontSize: 20, fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

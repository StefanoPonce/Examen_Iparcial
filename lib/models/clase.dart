class Clase {
  final String nombre;
  final String profesor;
  List<double> notas;

  Clase({
    required this.nombre,
    required this.profesor,
    this.notas = const [],
  });

  double get promedio {
    if (notas.isEmpty) return 0.0;
    return notas.reduce((a, b) => a + b) / notas.length;
  }
}

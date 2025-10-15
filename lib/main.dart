import 'package:flutter/material.dart';
import 'views/home_screen.dart';

void main() {
  runApp(const MiControlAcademico());
}

class MiControlAcademico extends StatelessWidget {
  const MiControlAcademico({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mi Control Académico',
      theme: ThemeData(
        primarySwatch: Colors.deepOrange,
      ),
      home: HomeScreen(),
    );
  }
}

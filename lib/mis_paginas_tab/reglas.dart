import 'package:flutter/material.dart';

class ReglasPantalla extends StatelessWidget {
  const ReglasPantalla({super.key});
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text("Juego Geometrico", style: TextStyle(color: Colors.black, fontSize: 18)),
          const SizedBox(height: 10),
          Image.network('https://raw.githubusercontent.com/OsvaldoArellano/Imagenes-para-flutter-6-J-11-febrero-2026/refs/heads/main/d.png', width: 200, height: 200),
        ],
      ),
    );
  }
}
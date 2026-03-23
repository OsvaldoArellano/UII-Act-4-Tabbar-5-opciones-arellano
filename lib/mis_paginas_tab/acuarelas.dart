import 'package:flutter/material.dart';

class AcuarelasPantalla extends StatelessWidget {
  const AcuarelasPantalla({super.key});
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text("Set de Acuarelas", style: TextStyle(color: Colors.black, fontSize: 18)),
          const SizedBox(height: 10),
          Image.network('https://raw.githubusercontent.com/OsvaldoArellano/Imagenes-para-flutter-6-J-11-febrero-2026/refs/heads/main/f.png', width: 200, height: 200),
        ],
      ),
    );
  }
}
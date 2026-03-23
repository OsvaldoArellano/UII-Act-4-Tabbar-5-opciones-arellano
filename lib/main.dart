import 'package:flutter/material.dart';
import 'mis_paginas_tab/inicio.dart';
import 'mis_paginas_tab/hojas.dart';
import 'mis_paginas_tab/fichas.dart';
import 'mis_paginas_tab/reglas.dart';
import 'mis_paginas_tab/acuarelas.dart';

void main() => runApp(const MiCasitaApp());

class MiCasitaApp extends StatelessWidget {
  const MiCasitaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'La Casita De Papel',
      theme: ThemeData(primarySwatch: Colors.red),
      // Definimos las rutas nombradas
      initialRoute: '/',
      routes: {
        '/': (context) => const PantallaBase(index: 0),
        '/hojas': (context) => const PantallaBase(index: 1),
        '/fichas': (context) => const PantallaBase(index: 2),
        '/reglas': (context) => const PantallaBase(index: 3),
        '/color': (context) => const PantallaBase(index: 4),
      },
    );
  }
}

class PantallaBase extends StatelessWidget {
  final int index;
  const PantallaBase({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    // Lista de pantallas para mostrar según el índice
    final List<Widget> paginas = [
      const InicioPantalla(),
      const HojasPantalla(),
      const FichasPantalla(),
      const ReglasPantalla(),
      const AcuarelasPantalla(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("La Casita De Papel", style: TextStyle(color: Colors.white)),
        backgroundColor: const Color.fromARGB(255, 255, 17, 0),
        centerTitle: true,
      ),
      body: paginas[index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        type: BottomNavigationBarType.fixed, // Para que se vean los 5 iconos
        backgroundColor: const Color.fromARGB(255, 255, 17, 0),
        selectedItemColor: const Color.fromARGB(255, 226, 121, 156),
        unselectedItemColor: Colors.white,
        onTap: (int i) {
          // Navegación por rutas nombradas
          switch (i) {
            case 0: Navigator.pushReplacementNamed(context, '/'); break;
            case 1: Navigator.pushReplacementNamed(context, '/hojas'); break;
            case 2: Navigator.pushReplacementNamed(context, '/fichas'); break;
            case 3: Navigator.pushReplacementNamed(context, '/reglas'); break;
            case 4: Navigator.pushReplacementNamed(context, '/color'); break;
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Inicio"),
          BottomNavigationBarItem(icon: Icon(Icons.description), label: "Hojas"),
          BottomNavigationBarItem(icon: Icon(Icons.grid_view), label: "Fichas"),
          BottomNavigationBarItem(icon: Icon(Icons.straighten), label: "Reglas"),
          BottomNavigationBarItem(icon: Icon(Icons.palette), label: "Color"),
        ],
      ),
    );
  }
}
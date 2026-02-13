import 'package:flutter/material.dart';

void main() {
  runApp(const ComputrabajoApp());
}

class ComputrabajoApp extends StatelessWidget {
  const ComputrabajoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
          titleTextStyle: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
      home: const ComputrabajoHomePage(),
    );
  }
}

class ComputrabajoHomePage extends StatelessWidget {
  const ComputrabajoHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Computrabajo"),
        centerTitle: true,
        actions: const [
          Icon(Icons.computer),
          SizedBox(width: 10),
          Icon(Icons.person),
          SizedBox(width: 15),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Expanded(
              child: Row(
                children: [
                  Expanded(
                    child: CategoryCard(title: "Laptops", color: Colors.orange),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: CategoryCard(
                      title: "Teclados",
                      color: Colors.yellow[700]!,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 15),
            Expanded(
              child: Row(
                children: [
                  Expanded(
                    child: CategoryCard(
                      title: "Monitores",
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: CategoryCard(title: "Gaming", color: Colors.green),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 15),
            Expanded(
              child: Row(
                children: [
                  Expanded(
                    child: CategoryCard(title: "Soporte", color: Colors.blue),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: CategoryCard(title: "Ofertas", color: Colors.red),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CategoryCard extends StatelessWidget {
  const CategoryCard({super.key, required this.title, required this.color});

  final String title;
  final Color color;

  // Esta función determina si un color es "claro" u "oscuro"
  // y devuelve el color de texto apropiado (negro o blanco).
  Color getTextColorForBackground(Color backgroundColor) {
    // El valor de luminosidad va de 0.0 (oscuro) a 1.0 (claro).
    // Un umbral de 0.5 es un buen punto de partida.
    if (ThemeData.estimateBrightnessForColor(backgroundColor) ==
        Brightness.light) {
      return Colors.black;
    } else {
      return Colors.white;
    }
  }

  @override
  Widget build(BuildContext context) {
    final textColor = getTextColorForBackground(color);

    return Card(
      color: color,
      child: Center(
        child: Text(
          title,
          style: TextStyle(
            color: textColor,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}

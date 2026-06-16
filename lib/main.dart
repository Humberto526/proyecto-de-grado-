import 'package:flutter/material.dart';
import 'app/app.dart';
void main() {
  runApp(const MiApp());
  runApp(const EspaciosApp());
}

class MiApp extends StatelessWidget {
  const MiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mi Proyecto',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Mi Primera App Flutter'),
        ),
        body: const Center(
          child: Text(
            'Hola Mundo',
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
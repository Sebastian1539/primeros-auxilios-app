import 'package:flutter/material.dart';
import 'pages/login_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Primeros Auxilios',
      theme: ThemeData(
        colorSchemeSeed: Colors.green, // paleta basada en verde
        useMaterial3: true, // ✅ activa Material 3 (para íconos modernos)
        brightness: Brightness.light,
        iconTheme: const IconThemeData(color: Colors.green),
        textTheme: const TextTheme(
          bodyMedium: TextStyle(fontSize: 16),
        ),
      ),
      home: const LoginPage(),
    );
  }
}

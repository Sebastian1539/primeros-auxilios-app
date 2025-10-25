import 'package:flutter/material.dart';
import '../data/guias_data.dart';

class GuiaDetallePage extends StatelessWidget {
  final Guia guia;

  const GuiaDetallePage({super.key, required this.guia});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(guia.titulo),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Image.asset(
                  guia.icono,
                  width: 100,
                  height: 100,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                guia.contenido,
                style: const TextStyle(fontSize: 18, height: 1.5),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

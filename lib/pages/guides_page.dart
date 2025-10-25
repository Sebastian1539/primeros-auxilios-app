import 'package:flutter/material.dart';
import '../data/guias_data.dart';
import 'guia_detalle_page.dart';

class GuiasPage extends StatelessWidget {
  const GuiasPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Guías de Primeros Auxilios"),
        backgroundColor: Colors.green,
      ),
      body: ListView.builder(
        itemCount: guias.length,
        itemBuilder: (context, index) {
          final guia = guias[index];
          return Card(
            margin: const EdgeInsets.all(10),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            elevation: 3,
            child: ListTile(
              leading: Image.asset(
                guia.icono,
                width: 50,
                height: 50,
              ),
              title: Text(
                guia.titulo,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(guia.descripcion),
              trailing: const Icon(Icons.arrow_forward_ios, color: Colors.green),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => GuiaDetallePage(guia: guia),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

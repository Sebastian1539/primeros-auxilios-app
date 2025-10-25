import 'package:flutter/material.dart';
import '../models/user_model.dart';

class SavedGuidesPage extends StatelessWidget {
  final UserModel user;
  const SavedGuidesPage({required this.user, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Mis guías guardadas"), backgroundColor: Colors.green),
      body: const Center(
        child: Text(
          "Aquí se mostrarán las guías que descargaste previamente.",
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}

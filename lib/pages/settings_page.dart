import 'package:flutter/material.dart';
import '../models/user_model.dart';

class SettingsPage extends StatelessWidget {
  final UserModel user;
  const SettingsPage({required this.user, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Configuración"), backgroundColor: Colors.green),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.person, color: Colors.green),
            title: const Text("Perfil de usuario"),
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => _simplePage("Perfil de usuario", user.username)));
            },
          ),
          ListTile(
            leading: const Icon(Icons.notifications, color: Colors.green),
            title: const Text("Notificaciones"),
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => _simplePage("Notificaciones", "Configura tus alertas.")));
            },
          ),
          ListTile(
            leading: const Icon(Icons.language, color: Colors.green),
            title: const Text("Idioma"),
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => _simplePage("Idioma", "Español (predeterminado)")));
            },
          ),
          ListTile(
            leading: const Icon(Icons.info_outline, color: Colors.green),
            title: const Text("Acerca de la app"),
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => _simplePage(
                "Acerca de la app",
                "App de Primeros Auxilios\nVersión 1.0.0\nDesarrollada para ayudar a salvar vidas.",
              )));
            },
          ),
        ],
      ),
    );
  }

  Widget _simplePage(String title, String content) {
    return Scaffold(
      appBar: AppBar(title: Text(title), backgroundColor: Colors.green),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Text(content, style: const TextStyle(fontSize: 18)),
        ),
      ),
    );
  }
}

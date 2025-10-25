import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/user_model.dart';
import 'guides_page.dart';
import 'saved_guides_page.dart';
import 'settings_page.dart';

class HomePage extends StatelessWidget {
  final UserModel user;
  const HomePage({required this.user, super.key});

  Future<void> _callEmergency() async {
    final Uri phoneUri = Uri(scheme: 'tel', path: '105');
    if (await canLaunchUrl(phoneUri)) {
      await launchUrl(phoneUri);
    } else {
      throw 'No se pudo abrir el marcador';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Logo superior izquierdo
              Row(
                children: [
                  Image.asset('assets/logo.png', height: 50),
                  const SizedBox(width: 10),
                  const Text(
                    "Primeros Auxilios",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 40),

              // Botón grande "Llamar al 105"
              Center(
                child: ElevatedButton.icon(
                  onPressed: _callEmergency,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 80, vertical: 25),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  icon: const Icon(Icons.phone, size: 40, color: Colors.white),
                  label: const Text(
                    'LLAMAR AL 105',
                    style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white),
                  ),
                ),
              ),

              const SizedBox(height: 40),

              // Secciones inferiores
              Expanded(
                child: ListView(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.menu_book, color: Colors.green),
                      title: const Text("Guías de primeros auxilios"),
                      trailing: const Icon(Icons.arrow_forward_ios, size: 18),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const GuiasPage(), // ✅ corregido
                          ),
                        );
                      },
                    ),

                    const Divider(),

                    ListTile(
                      leading: const Icon(Icons.bookmark, color: Colors.green),
                      title: const Text("Mis guías guardadas"),
                      trailing: const Icon(Icons.arrow_forward_ios, size: 18),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => SavedGuidesPage(user: user),
                          ),
                        );
                      },
                    ),
                    const Divider(),

                    ListTile(
                      leading: const Icon(Icons.settings, color: Colors.green),
                      title: const Text("Configuración"),
                      trailing: const Icon(Icons.arrow_forward_ios, size: 18),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => SettingsPage(user: user),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

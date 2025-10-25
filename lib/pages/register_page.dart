import 'package:flutter/material.dart';
import '../database/db_helper.dart';
import '../models/user_model.dart';
import '../widgets/profile_selector.dart';
import 'login_page.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final db = DBHelper();
  final _formKey = GlobalKey<FormState>();

  String username = '';
  String email = '';
  String phone = '';
  String password = '';
  String profileImage = '';

  void register() async {
    if (_formKey.currentState!.validate() && profileImage.isNotEmpty) {
      await db.insertUser(UserModel(
        username: username,
        email: email,
        phone: phone,
        password: password,
        profileImage: profileImage,
      ));

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Usuario registrado con éxito')),
      );

      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (_) => const LoginPage()));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: const Text("Registrarse"), backgroundColor: Colors.green),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                const SizedBox(height: 10),
                TextFormField(
                  decoration: const InputDecoration(labelText: 'Nombre de usuario'),
                  onChanged: (v) => username = v,
                  validator: (v) => v!.isEmpty ? 'Ingrese un nombre' : null,
                ),
                TextFormField(
                  decoration: const InputDecoration(labelText: 'Correo electrónico'),
                  onChanged: (v) => email = v,
                  validator: (v) => v!.isEmpty ? 'Ingrese un correo' : null,
                ),
                TextFormField(
                  decoration: const InputDecoration(labelText: 'Teléfono'),
                  onChanged: (v) => phone = v,
                  validator: (v) => v!.isEmpty ? 'Ingrese un teléfono' : null,
                ),
                TextFormField(
                  decoration: const InputDecoration(labelText: 'Contraseña'),
                  obscureText: true,
                  onChanged: (v) => password = v,
                  validator: (v) => v!.isEmpty ? 'Ingrese una contraseña' : null,
                ),
                const SizedBox(height: 20),
                const Text("Elige una foto de perfil:"),
                const SizedBox(height: 10),
                ProfileSelector(onSelected: (img) => profileImage = img),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: register,
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                  child: const Text("Registrarse"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

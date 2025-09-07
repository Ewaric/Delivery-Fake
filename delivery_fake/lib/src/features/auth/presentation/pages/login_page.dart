import 'package:flutter/material.dart';
import '../controllers/auth_controller.dart.dart';

class LoginPage extends StatefulWidget {
  final AuthController controller;

  const LoginPage({super.key, required this.controller});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();
  bool loading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Login")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: emailCtrl,
              decoration: const InputDecoration(labelText: "Email"),
            ),
            TextField(
              controller: passCtrl,
              decoration: const InputDecoration(labelText: "Senha"),
              obscureText: true,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () async {
                setState(() => loading = true);
                final user = await widget.controller.login(
                  emailCtrl.text,
                  passCtrl.text,
                );
                setState(() => loading = false);

                if (user != null && mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Bem-vindo ${user.name}")),
                  );
                }
              },
              child: loading
                  ? const CircularProgressIndicator()
                  : const Text("Entrar"),
            ),
          ],
        ),
      ),
    );
  }
}

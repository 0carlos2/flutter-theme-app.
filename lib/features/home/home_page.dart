import 'package:flutter/material.dart';
import '../../main.dart'; // Para acceder a themeNotifier
import '../auth/login_page.dart';
import '../auth/register_page.dart';
import '../config/config_page.dart';


class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Theme App'),
        actions: [
          
          ValueListenableBuilder<ThemeMode>(
            valueListenable: themeNotifier,
            builder: (_, currentMode, __) {
              return Switch(
                value: currentMode == ThemeMode.dark,
                onChanged: (isDark) {
                  themeNotifier.value =
                      isDark ? ThemeMode.dark : ThemeMode.light;
                },
                activeTrackColor: Colors.blueAccent,
                activeColor: Colors.white,
              );
            },
          ),
          const SizedBox(width: 10),
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Gestión de Temas en Flutter',
                style: Theme.of(context).textTheme.headlineSmall,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                child: const Text('Ir a Login'),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const LoginPage()),
                  );
                },
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                child: const Text('Ir a Registro'),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const RegisterPage()),
                  );
                },
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                child: const Text('Ir a Config (Tema Local)'),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const ConfigPage()),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

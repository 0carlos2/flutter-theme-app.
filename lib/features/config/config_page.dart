import 'package:flutter/material.dart';


class ConfigPage extends StatelessWidget {
  const ConfigPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Configuración'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Configuración Global',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 10),
            const Text('Estos elementos usan el tema global de la app:'),
            const SizedBox(height: 16),
            const Card(
              child: ListTile(
                leading: Icon(Icons.settings),
                title: Text('Opción global 1'),
              ),
            ),
            ElevatedButton(
              onPressed: () {},
              child: const Text('Botón Global'),
            ),
            const Divider(height: 40),

            // --- SECCIÓN DE TEMA LOCAL ---
            Theme(
              data: Theme.of(context).copyWith(
                colorScheme: Theme.of(context).colorScheme.copyWith(
                      primary: Colors.purple,
                      onPrimary: Colors.white,
                    ),
                cardColor: Colors.purple[50],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Configuración Local (Anulada)',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 10),
                  const Text(
                      'Estos elementos usan un tema local (Theme.copyWith):'),
                  const SizedBox(height: 16),
                  Card(
                    child: ListTile(
                      leading: Icon(
                        Icons.local_activity,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                      title: const Text('Opción local 1'),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {},
                    child: const Text('Botón Local'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class DeuxiemeScreen extends StatelessWidget {
  final String valeur;

  const DeuxiemeScreen({super.key, required this.valeur});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Deuxième écran')),
      body: Center(
        child: Text('$valeur', style: const TextStyle(fontSize: 24)),
      ),
    );
  }
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Premier écran')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: controller,
              decoration: const InputDecoration(
                labelText: 'Entrez une valeur',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                final valeur = controller.text;

                context.go('/deuxieme?valeur=$valeur');
              },
              child: const Text('Envoyer'),
            ),
          ],
        ),
      ),
    );
  }
}

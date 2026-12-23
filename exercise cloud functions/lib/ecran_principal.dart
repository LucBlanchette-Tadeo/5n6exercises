import 'package:cloud_functions/cloud_functions.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class EcranPrincipal extends StatefulWidget {
  const EcranPrincipal({super.key});

  @override
  State<EcranPrincipal> createState() => _EcranPrincipalState();
}

class _EcranPrincipalState extends State<EcranPrincipal> {
  final TextEditingController _nombreController1 = TextEditingController();
  final TextEditingController _nombreController2 = TextEditingController();
  final TextEditingController _nombreController3 = TextEditingController();
  int? _resultat;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Multiplier'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _nombreController1,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              decoration: const InputDecoration(
                labelText: 'Nombre 1',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _nombreController2,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              decoration: const InputDecoration(
                labelText: 'Nombre 2',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _nombreController3,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              decoration: const InputDecoration(
                labelText: 'Nombre 3',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () async {
                final nombre1 = int.tryParse(_nombreController1.text);
                final nombre2 = int.tryParse(_nombreController2.text);
                final nombre3 = int.tryParse(_nombreController3.text);
                if (nombre1 == null || nombre2 == null || nombre3 == null)
                  return;
                final reponse = await FirebaseFunctions.instance
                    .httpsCallable('multiplier')
                    .call<int>({
                      'nombre1': nombre1,
                      'nombre2': nombre2,
                      'nombre3': nombre3,
                    });
                setState(() {
                  _resultat = reponse.data;
                });
              },
              child: const Text('Calculer'),
            ),
            const SizedBox(height: 16),
            Text('Résultat : $_resultat'),
          ],
        ),
      ),
    );
  }
}

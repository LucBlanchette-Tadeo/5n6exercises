import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Prénoms',
      home: const ListePrenoms(),
    );
  }
}

class ListePrenoms extends StatefulWidget {
  const ListePrenoms({super.key});

  @override
  State<ListePrenoms> createState() => _ListePrenomsState();
}

class _ListePrenomsState extends State<ListePrenoms> {
  List<String> prenoms = ['Alice', 'Thomas', 'Sophie', 'Mathieu', 'Camille'];

  @override
  void initState() {
    super.initState();

    prenoms.shuffle();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Classe les prénoms')),
      body: ListView.builder(
        itemCount: prenoms.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(prenoms[index]),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  onPressed: () {
                    monter(index);
                  },
                  icon: const Icon(Icons.arrow_upward),
                ),
                IconButton(
                  onPressed: () {
                    descendre(index);
                  },
                  icon: const Icon(Icons.arrow_downward),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  void monter(int index) {
    if (index == 0) {
      return;
    }

    setState(() {
      final temp = prenoms[index];

      prenoms[index] = prenoms[index - 1];
      prenoms[index - 1] = temp;
    });

    verifierVictoire();
  }

  void descendre(int index) {
    if (index == prenoms.length - 1) {
      return;
    }

    setState(() {
      final temp = prenoms[index];

      prenoms[index] = prenoms[index + 1];
      prenoms[index + 1] = temp;
    });

    verifierVictoire();
  }

  void verifierVictoire() {
    for (int i = 0; i < prenoms.length - 1; i++) {
      if (prenoms[i].compareTo(prenoms[i + 1]) > 0) {
        return;
      }
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('🎉 Félicitations ! La liste est en ordre !'),
      ),
    );

    setState(() {
      prenoms.shuffle();
    });
  }
}

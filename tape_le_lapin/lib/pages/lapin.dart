import 'dart:async';
import 'dart:ffi';
import 'dart:math';

import 'package:flutter/material.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  Timer? _minuterie;

  final Random _random = Random();

  int _positionLapin = 0;
  int _scoreBonk = 0;
  int _scoreZloop = 0;
  @override
  void initState() {
    super.initState();
    _nouvellePosition();

    _positionLapin = _random.nextInt(4);
  }

  void dispose() {
    _minuterie?.cancel();
    super.dispose();
  }

  void _nouvellePosition() {
    _minuterie?.cancel();
    setState(() {
      _positionLapin = _random.nextInt(4);
    });

    _minuterie = Timer(const Duration(seconds: 1), () {
      _nouvellePosition();
    });
  }

  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            const Text('Tape le 🐇', style: TextStyle(fontSize: 40)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text(
                  "Bonk : $_scoreBonk",
                  style: TextStyle(color: Colors.green, fontSize: 30),
                ),
                Text(
                  "Bonk : $_scoreZloop",
                  style: TextStyle(color: Colors.red, fontSize: 30),
                ),
              ],
            ),
            GridView.count(
              shrinkWrap: true, // Dimensionner selon le contenu
              physics: NeverScrollableScrollPhysics(), // Empêcher de scroller4
              crossAxisCount: 2, // Nombre de colonnes
              mainAxisSpacing: 20, // Espacement vertical
              crossAxisSpacing: 20, // Espacement horizontal
              padding: EdgeInsets.all(20), // Espacement autour
              children: List.generate(4, (index) {
                String emoji = _positionLapin == index ? "🐇" : "🐹";
                return ElevatedButton(
                  onPressed: () {
                    setState(() {
                      if (index == _positionLapin) {
                        _scoreBonk++;
                      } else {
                        _scoreZloop++;
                      }

                      _positionLapin = _random.nextInt(4);
                    });
                  },
                  child: Text(emoji, style: TextStyle(fontSize: 100)),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}

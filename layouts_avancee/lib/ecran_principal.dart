import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class EcranPrincipal extends StatefulWidget {
  const EcranPrincipal({super.key});

  @override
  State<EcranPrincipal> createState() => _EcranPrincipalState();
}

class _EcranPrincipalState extends State<EcranPrincipal> {
  final Map<String, Color> _couleurs = {
    'Rouge': Colors.red,
    'Orange': Colors.orange,
    'Jaune': Colors.yellow,
    'Vert': Colors.green,
    'Bleu': Colors.blue,
    'Mauve': Colors.purple,
    'Rose': Colors.pink,
  };

  Color _couleur = Colors.red;
  String? _nomChoisi;

  // ÉTAPE 1 : créer la variable qui garde les noms venus de Firestore.
  // C'est une liste de textes, vide au départ parce qu'on n'a rien chargé.
  List<String> _noms = [];

  // ÉTAPE 3 : charger les couleurs au démarrage.
  // initState roule une seule fois, quand l'écran s'ouvre.
  @override
  void initState() {
    super.initState();
    _chargerCouleurs();
  }

  // ÉTAPE 2 : aller chercher les couleurs dans Firestore.
  Future<void> _chargerCouleurs() async {
    // a) Aller chercher toutes les fiches de la collection couleurs.
    // await, parce que la réponse prend du temps à arriver.
    final resultat = await FirebaseFirestore.instance
        .collection('couleurs')
        .get();

    // b) Si l'écran a été fermé pendant l'attente, on arrête là.
    if (!mounted) return;

    // c) resultat.docs est la liste des fiches. Pour chaque fiche (doc), on
    // prend le champ nom. On range tout ça dans _noms, et setState redessine.
    setState(() {
      _noms = resultat.docs.map((doc) => doc['nom'] as String).toList();
    });
  }

  Future<void> _remplirFirestore() async {
    for (final nom in _couleurs.keys) {
      await FirebaseFirestore.instance.collection('couleurs').doc(nom).set({
        'nom': nom,
      });
    }
    await _chargerCouleurs();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Couleurs Firestore'),
      ),
      drawer: Drawer(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                DropdownButton<String>(
                  isExpanded: true,
                  hint: const Text('Choisis une couleur'),
                  value: _nomChoisi,
                  // ÉTAPE 4 : remplir la liste déroulante avec _noms.
                  // Pour chaque nom, on crée un élément cliquable.
                  // value est ce qu'on reçoit au clic, child est ce qu'on voit.
                  items: _noms
                      .map(
                        (nom) => DropdownMenuItem<String>(
                          value: nom,
                          child: Text(nom),
                        ),
                      )
                      .toList(),
                  onChanged: (nom) {
                    // ÉTAPE 5 : changer la couleur quand on clique.
                    // nom contient le texte cliqué, par exemple 'Bleu'.
                    if (nom == null) return;
                    setState(() {
                      // Le nom à afficher dans la liste.
                      _nomChoisi = nom;
                      // _couleurs[nom] trouve la vraie couleur de ce nom.
                      // ?? veut dire : si on la trouve pas, prends rouge.
                      _couleur = _couleurs[nom] ?? Colors.red;
                    });
                  },
                ),
                const Spacer(),
                ElevatedButton(
                  onPressed: _remplirFirestore,
                  child: const Text('Remplir Firestore'),
                ),
              ],
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(child: Container(color: _couleur)),
            Expanded(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(flex: 2, child: Container(color: _couleur)),
                  const Spacer(flex: 1),
                ],
              ),
            ),
            Expanded(child: Container(color: _couleur)),
            Expanded(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(flex: 3, child: Container(color: _couleur)),
                  const Spacer(flex: 2),
                  Expanded(flex: 3, child: Container(color: _couleur)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

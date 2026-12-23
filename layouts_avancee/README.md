# Couleurs avec Firestore

La liste déroulante du tiroir se remplit avec les fiches de la collection
`couleurs`. Chaque fiche a un champ `nom`. Cliquer sur un nom change la couleur
des blocs. Tout se passe dans `lib/ecran_principal.dart`, ÉTAPE 1 à ÉTAPE 5.

## Démarrer

1. Terminal 1 : `firebase emulators:start`
2. Terminal 2 : `flutter run`
3. Dans le tiroir, cliquer une fois sur « Remplir Firestore ».
4. Voir les fiches : <http://127.0.0.1:4000/firestore>

Les fiches s'effacent quand les émulateurs s'arrêtent : recliquer sur le bouton.

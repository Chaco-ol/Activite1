# 📺 Streaming App — Flutter MVC

Application mobile de streaming développée avec Flutter, structurée selon le patron de conception **MVC (Modèle-Vue-Contrôleur)**.

---

## Structure du projet

```
lib/
├── models/
│   ├── emission.dart
│   └── diffusion.dart
├── controllers/
│   └── emission_controller.dart
├── views/
│   ├── home_page.dart
│   ├── grille_emissions.dart
│   ├── carte_emission.dart
│   └── detail_page.dart
└── main.dart
```

---

##  Répartition des responsabilités

### Modèle (`models/`)
Le modèle gère uniquement les données de l'application, sans aucun import Flutter. Le fichier `emission.dart` définit ce qu'est une émission avec ses propriétés comme le tag, l'image, le nom, la chaîne et ses diffusions. Le fichier `diffusion.dart` définit ce qu'est une diffusion avec son numéro et sa date.

### Contrôleur (`controllers/`)
Le contrôleur gère toute la logique métier entre les données et l'interface. La méthode `loadEmissions()` crée et charge les données mockées. La méthode `getEmissions()` retourne la liste des émissions aux vues. La méthode `onEmissionSelected()` prépare l'émission choisie pour la navigation. La méthode `_genererDiffusions()` génère les diffusions de manière aléatoire.

### Vue (`views/`)
Les vues affichent uniquement l'interface utilisateur et ne contiennent aucune logique métier. La `home_page.dart` est la page principale qui utilise le contrôleur pour obtenir les données. La `grille_emissions.dart` affiche la grille et reçoit une liste d'émissions. La `carte_emission.dart` est un widget purement visuel qui affiche une carte émission. La `detail_page.dart` affiche le détail et les diffusions d'une émission sélectionnée.

---

## Comment exécuter l'application

Pour exécuter l'application, commencez par installer les dépendances avec la commande `flutter pub get`. Ensuite vérifiez les appareils disponibles avec `flutter devices`. Enfin lancez l'application avec `flutter run` sur un appareil Android connecté, `flutter run -d emulator-5554` sur un émulateur, ou `flutter run -d chrome` sur Chrome.

---

##  Comment tester l'application

Pour tester la grille, lancez l'application et vérifiez que les 6 émissions apparaissent correctement avec leurs images et leurs textes.

Pour tester la navigation, cliquez sur une émission et vérifiez que l'animation Hero se déclenche, que la page détail s'ouvre correctement et que le nom ainsi que la chaîne sont bien affichés.

Pour tester les diffusions, ouvrez une page détail et vérifiez que 5 diffusions sont listées avec des numéros et des dates générés aléatoirement.

Pour tester le retour arrière, cliquez sur le bouton retour et vérifiez que l'animation Hero inverse se déclenche et que l'application revient bien à la grille principale.

---

## 📦 Dépendances

```yaml
dependencies:
  flutter:
    sdk: flutter
  responsive_grid: ^2.1.5
```

---

## 👤 Auteur
**Chaco-ol** — [github.com/Chaco-ol](https://github.com/Chaco-ol)
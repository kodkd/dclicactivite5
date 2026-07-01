# Qualité Mobile S5 — Projet corrigé

## Lancer le projet
```bash
flutter pub get
flutter run
```

## Lancer les tests
```bash
# Tests unitaires + tests de widgets
flutter test

# Test d'intégration (nécessite un émulateur/appareil connecté)
flutter test integration_test/app_test.dart
```

## Analyser les performances avec DevTools
```bash
flutter run
# puis, dans un second terminal :
flutter pub global activate devtools
flutter pub global run devtools
```
Ouvrez ensuite l'URL DevTools affichée dans la console et connectez-la à
l'application en cours d'exécution.

## Structure du projet
```
lib/
  main.dart                     -> UI (MonApplication, PageAccueil, DetailPage)
  models/etudiant.dart          -> Modèle Etudiant
  services/moyenne_calculator.dart -> Logique de calcul isolée et testable
test/
  moyenne_calculator_test.dart  -> Tests unitaires
  widget_test.dart              -> Tests de widgets
integration_test/
  app_test.dart                 -> Test d'intégration (scénario complet)
```

## Remarque
Ce projet a été corrigé et rédigé dans un environnement sans SDK Flutter
installé (pas d'émulateur/simulateur disponible). Le code a donc été relu
et corrigé manuellement, mais n'a pas pu être compilé ni exécuté ici.
Avant la remise, lancez `flutter pub get`, `flutter run` puis `flutter test`
sur votre machine pour vérifier que tout fonctionne, et prenez les captures
d'écran demandées (application, boîte de dialogue, page de détails,
DevTools) à ce moment-là.

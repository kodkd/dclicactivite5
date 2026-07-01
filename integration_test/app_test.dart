import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:qualite_mobile_s5/main.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('Scénario de bout en bout', () {
    testWidgets(
        'Étape 1 : appui sur un étudiant -> Étape 2 : la page de détails '
        "s'ouvre et affiche son nom", (WidgetTester tester) async {
      await tester.pumpWidget(const MonApplication());
      await tester.pumpAndSettle();

      // Étape 1 : l'écran d'accueil affiche bien la liste.
      expect(find.text('Liste des étudiants'), findsOneWidget);
      expect(find.text('Nom: Alice'), findsOneWidget);

      // Étape 2 : on touche la ligne d'Alice.
      await tester.tap(find.text('Nom: Alice'));
      await tester.pumpAndSettle();

      // Étape 3 : la page de détails s'ouvre et affiche le bon nom.
      expect(find.text("Détails de l'étudiant"), findsOneWidget);
      expect(find.text("Nom de l'étudiant : Alice"), findsOneWidget);
      expect(find.text('Moyenne : 17.25'), findsOneWidget);

      // Étape 4 : on revient à l'écran précédent.
      await tester.pageBack();
      await tester.pumpAndSettle();

      expect(find.text('Liste des étudiants'), findsOneWidget);

      // Étape 5 : on teste également le bouton de calcul de moyenne.
      await tester.tap(find.text('Calculer la moyenne de la classe'));
      await tester.pumpAndSettle();

      expect(find.text('Moyenne des étudiants'), findsOneWidget);
      expect(find.textContaining('14.35'), findsOneWidget);
    });
  });
}

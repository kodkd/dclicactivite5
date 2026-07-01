import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:qualite_mobile_s5/main.dart';

void main() {
  group('PageAccueil - tests de widgets', () {
    testWidgets('affiche le titre "Liste des étudiants"',
        (WidgetTester tester) async {
      await tester.pumpWidget(const MonApplication());

      expect(find.text('Liste des étudiants'), findsOneWidget);
    });

    testWidgets('affiche les noms des étudiants attendus',
        (WidgetTester tester) async {
      await tester.pumpWidget(const MonApplication());

      expect(find.text('Nom: Alice'), findsOneWidget);
      expect(find.text('Nom: Bob'), findsOneWidget);
      expect(find.text('Nom: Charlie'), findsOneWidget);
      expect(find.text('Nom: David'), findsOneWidget);
      expect(find.text('Nom: Eve'), findsOneWidget);
    });

    testWidgets(
        'un appui sur "Calculer la moyenne de la classe" affiche la boîte '
        'de dialogue avec le texte attendu', (WidgetTester tester) async {
      await tester.pumpWidget(const MonApplication());

      // Le bouton n'est pas encore visible tant que le dialogue n'est
      // pas déclenché.
      expect(find.text('Moyenne des étudiants'), findsNothing);

      await tester.tap(find.text('Calculer la moyenne de la classe'));
      await tester.pumpAndSettle();

      expect(find.text('Moyenne des étudiants'), findsOneWidget);
      expect(find.textContaining('La moyenne des étudiants est :'),
          findsOneWidget);

      // On referme le dialogue pour vérifier que le bouton OK fonctionne.
      await tester.tap(find.text('OK'));
      await tester.pumpAndSettle();

      expect(find.text('Moyenne des étudiants'), findsNothing);
    });
  });
}

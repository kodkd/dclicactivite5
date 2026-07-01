import 'package:flutter_test/flutter_test.dart';
import 'package:qualite_mobile_s5/models/etudiant.dart';
import 'package:qualite_mobile_s5/services/moyenne_calculator.dart';

void main() {
  group('MoyenneCalculator.calculerMoyenne', () {
    test('cas simple : deux étudiants (10.0 et 14.0) -> moyenne 12.0', () {
      final etudiants = [
        const Etudiant(nom: 'Test1', moyenne: 10.0),
        const Etudiant(nom: 'Test2', moyenne: 14.0),
      ];

      final resultat = MoyenneCalculator.calculerMoyenne(etudiants);

      expect(resultat, 12.0);
    });

    test('cas varié : cinq étudiants du support -> moyenne correcte', () {
      final etudiants = [
        const Etudiant(nom: 'Alice', moyenne: 17.25),
        const Etudiant(nom: 'Bob', moyenne: 16.5),
        const Etudiant(nom: 'Charlie', moyenne: 11.75),
        const Etudiant(nom: 'David', moyenne: 12.75),
        const Etudiant(nom: 'Eve', moyenne: 13.5),
      ];

      final resultat = MoyenneCalculator.calculerMoyenne(etudiants);

      // (17.25 + 16.5 + 11.75 + 12.75 + 13.5) / 5 = 71.75 / 5 = 14.35
      expect(resultat, closeTo(14.35, 0.001));
    });

    test('liste vide -> moyenne 0.0 (pas de division par zéro)', () {
      final resultat = MoyenneCalculator.calculerMoyenne(const []);

      expect(resultat, 0.0);
    });

    test('un seul étudiant -> moyenne égale à sa propre note', () {
      final etudiants = [const Etudiant(nom: 'Solo', moyenne: 15.0)];

      final resultat = MoyenneCalculator.calculerMoyenne(etudiants);

      expect(resultat, 15.0);
    });
  });
}

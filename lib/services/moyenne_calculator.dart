import '../models/etudiant.dart';

/// Service isolé (sans dépendance à l'UI) qui calcule la moyenne
/// d'une classe à partir d'une liste d'étudiants.
///
/// Isoler cette logique du widget permet d'écrire un test unitaire
/// simple, rapide et indépendant de Flutter (pas besoin de monter
/// un widget pour tester un calcul).
class MoyenneCalculator {
  /// Calcule la moyenne de la classe.
  ///
  /// BUG ORIGINAL CORRIGÉ :
  /// - `total` était redéclaré à chaque itération de la boucle
  ///   (`var total = 0;` DANS le for), ce qui réinitialisait la
  ///   variable à chaque tour et empêchait toute accumulation.
  /// - `etudiant.moyenne as int` tentait de caster un `double` en
  ///   `int` avec l'opérateur `as`, ce qui lève une exception
  ///   `TypeError` à l'exécution (le cast `as int` sur un double
  ///   n'est pas autorisé en Dart) et faisait de toute façon perdre
  ///   les décimales.
  ///
  /// La version corrigée utilise une seule variable `total` (double),
  /// accumule chaque moyenne, puis divise par le nombre d'étudiants.
  static double calculerMoyenne(List<Etudiant> etudiants) {
    if (etudiants.isEmpty) {
      return 0.0;
    }
    double total = 0.0;
    for (final etudiant in etudiants) {
      total += etudiant.moyenne;
    }
    return total / etudiants.length;
  }
}

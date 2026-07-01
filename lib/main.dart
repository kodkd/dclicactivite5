import 'package:flutter/material.dart';

import 'models/etudiant.dart';
import 'services/moyenne_calculator.dart';

void main() {
  runApp(const MonApplication());
}

/// Widget racine de l'application.
/// BUG CORRIGÉ : la classe était `StatelessWidget` mais ni le
/// constructeur ni `build` n'utilisaient `const` là où c'était
/// possible (optimisation demandée en partie 8).
class MonApplication extends StatelessWidget {
  const MonApplication({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Qualité Mobile S5',
      debugShowCheckedModeBanner: false,
      home: const PageAccueil(),
      routes: {
        '/details': (context) => const DetailPage(),
      },
    );
  }
}

class PageAccueil extends StatelessWidget {
  const PageAccueil({super.key});

  // Liste statique d'étudiants (données de démonstration).
  static const List<Etudiant> etudiants = [
    Etudiant(nom: 'Alice', moyenne: 17.25),
    Etudiant(nom: 'Bob', moyenne: 16.5),
    Etudiant(nom: 'Charlie', moyenne: 11.75),
    Etudiant(nom: 'David', moyenne: 12.75),
    Etudiant(nom: 'Eve', moyenne: 13.5),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Liste des étudiants'),
      ),
      body: Padding(
        // BUG CORRIGÉ (Partie 2/3) : `Padding` n'accepte qu'un seul
        // enfant via `child` ; on ne peut pas lui passer directement
        // `mainAxisAlignment`, `crossAxisAlignment` et `children`,
        // qui sont des propriétés de `Column` (ou `Flex`), pas de
        // `Padding`. Il fallait donc intercaler un widget
        // d'organisation (`Column`) entre `Padding` et la liste
        // d'enfants.
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            const Text(
              'Liste des étudiants et de leurs moyennes :',
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 16.0),
            Expanded(
              child: ListView.builder(
                itemCount: etudiants.length,
                itemBuilder: (context, index) {
                  final etudiant = etudiants[index];
                  return Container(
                    margin: const EdgeInsets.only(bottom: 16.0),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    child: ListTile(
                      title: Text('Nom: ${etudiant.nom}'),
                      subtitle: Text('Moyenne : ${etudiant.moyenne}'),
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          '/details',
                          arguments: etudiant,
                        );
                      },
                    ),
                  );
                },
              ),
            ),
            ElevatedButton(
              // BUG CORRIGÉ (Partie 2/3) : la chaîne utilisait un
              // guillemet typographique fermant (’) au lieu d'un
              // guillemet simple droit ('), ce qui cassait la
              // délimitation de la chaîne et provoquait une erreur
              // de compilation.
              child: const Text('Calculer la moyenne de la classe'),
              onPressed: () {
                // BUG CORRIGÉ (Partie 2/3) : le calcul est maintenant
                // délégué à MoyenneCalculator (logique isolée et
                // testable), qui corrige :
                //  - la redéclaration de `total` dans la boucle,
                //  - le cast invalide `as int` sur un double.
                final double moyenne =
                    MoyenneCalculator.calculerMoyenne(etudiants);
                afficherMoyenneDialog(context, moyenne);
              },
            ),
          ],
        ),
      ),
    );
  }

  /// Affiche la boîte de dialogue contenant la moyenne de la classe.
  void afficherMoyenneDialog(BuildContext context, double moyenne) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Moyenne des étudiants'),
          content: Text(
            'La moyenne des étudiants est : ${moyenne.toStringAsFixed(2)}',
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }
}

class DetailPage extends StatelessWidget {
  const DetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final etudiant = ModalRoute.of(context)!.settings.arguments as Etudiant;
    return Scaffold(
      appBar: AppBar(
        title: const Text("Détails de l'étudiant"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(
              "Nom de l'étudiant : ${etudiant.nom}",
              style: const TextStyle(fontSize: 18),
            ),
            Text(
              'Moyenne : ${etudiant.moyenne}',
              style: const TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}

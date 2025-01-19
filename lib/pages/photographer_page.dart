import 'package:flutter/material.dart';
import '../widgets/responsive_scaffold.dart';

/// Page présentant des informations sur le photographe.
/// 
/// Cette page affiche une description de Jolan Aklin, photographe et entrepreneur.
/// Elle s'adapte en fonction de la taille de l'écran :
/// - Grand écran : présentation en rangée.
/// - Petit écran : présentation en colonne.
class PhotographerPage extends StatelessWidget {
  /// Constructeur par défaut de la page [PhotographerPage].
  const PhotographerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveScaffold(
      body: Container(
        color: Colors.grey[800], // Couleur de fond gris foncé
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// Titre de la page.
                Text(
                  'Le Photographe',
                  style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                        color: Colors.white, // Texte blanc
                      ),
                ),
                const SizedBox(height: 20),
                /// Affichage du contenu selon la taille de l'écran.
                LayoutBuilder(
                  builder: (context, constraints) {
                    if (constraints.maxWidth > 800) {
                      // Grand écran - Affichage en rangée
                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Flexible(
                            flex: 1,
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Image.asset(
                                'assets/images/photographe.jpg',
                                fit: BoxFit.cover, // Image adaptée à son conteneur
                              ),
                            ),
                          ),
                          const SizedBox(width: 20),
                          Flexible(
                            flex: 2,
                            child: Text(
                              _photographerDescription,
                              style: const TextStyle(
                                fontSize: 16,
                                height: 1.5, // Hauteur de ligne augmentée pour améliorer la lisibilité
                                color: Colors.white,
                              ),
                              textAlign: TextAlign.justify,
                            ),
                          ),
                        ],
                      );
                    } else {
                      // Petit écran - Affichage en colonne
                      return Column(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.asset(
                              'assets/images/photographe.jpg',
                              fit: BoxFit.cover, // Image adaptée à son conteneur
                              height: 200, // Hauteur réduite pour petits écrans
                            ),
                          ),
                          const SizedBox(height: 20),
                          Text(
                            _photographerDescription,
                            style: const TextStyle(
                              fontSize: 16,
                              height: 1.5,
                              color: Colors.white,
                            ),
                            textAlign: TextAlign.justify,
                          ),
                        ],
                      );
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Description du photographe utilisée dans [PhotographerPage].
const String _photographerDescription = '''
Jolan Aklin, jeune entrepreneur de 22 ans, est passionné par la photographie et l'informatique. 
Depuis son plus jeune âge, Jolan a cultivé un intérêt profond pour capturer la beauté du monde 
qui l'entoure à travers son objectif, tout en se plongeant dans l'univers technologique.

En parallèle de sa passion pour la photographie, Jolan a fondé son entreprise, 
https://assistance-it.ch/, qui offre divers services informatiques tels que :

- Conseil informatique
- Assistance réseau
- Réseaux domestiques
- Réparations d'ordinateurs
- Récupération de données
- Sauvegarde et restauration de données

Avec un sens aigu du détail et une volonté d'aider les autres, Jolan s'efforce non seulement 
de capturer les instants précieux avec sa caméra, mais aussi de rendre la technologie plus 
accessible et fiable pour ses clients. Installé en Suisse à Neuchâtel, il partage son temps 
entre ses passions et son entreprise florissante, toujours avec l'envie d'apprendre et 
de se perfectionner.
''';

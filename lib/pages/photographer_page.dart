import 'package:flutter/material.dart';
import '../widgets/responsive_scaffold.dart';

class PhotographerPage extends StatelessWidget {
  const PhotographerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveScaffold(
      body: Container(
        color: Colors.grey[900], // Couleur de fond
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Le Photographe',
                  style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                        color: Colors.white, 
                      ),
                ),
                const SizedBox(height: 20),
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
                                'images/photographe.jpg',
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          const SizedBox(width: 20),
                          Flexible(
                            flex: 2,
                            child: Text(
                              "Jolan Aklin, jeune entrepreneur de 22 ans, est passionné par la photographie et l'informatique. Depuis son plus jeune âge, Jolan a cultivé un intérêt profond pour capturer la beauté du monde qui l'entoure à travers son objectif, tout en se plongeant dans l'univers technologique.\n\n"
                              "En parallèle de sa passion pour la photographie, Jolan a fondé son entreprise, https://assistance-it.ch/, qui offre divers services informatiques tels que :\n\n"
                              "- Conseil informatique\n"
                              "- Assistance réseau\n"
                              "- Réseaux domestiques\n"
                              "- Réparations d'ordinateurs\n"
                              "- Récupération de données\n"
                              "- Sauvegarde et restauration de données\n\n"
                              "Avec un sens aigu du détail et une volonté d'aider les autres, Jolan s'efforce non seulement de capturer les instants précieux avec sa caméra, mais aussi de rendre la technologie plus accessible et fiable pour ses clients. Installé en Suisse à Neuchâtel, il partage son temps entre ses passions et son entreprise florissante, toujours avec l'envie d'apprendre et de se perfectionner.",
                              style: const TextStyle(
                                fontSize: 16,
                                height: 1.5,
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
                              'images/photographe.jpg',
                              fit: BoxFit.cover,
                              height: 200, // Réduction de la hauteur pour petits écrans
                            ),
                          ),
                          const SizedBox(height: 20),
                          Text(
                            "Jolan Aklin, jeune entrepreneur de 22 ans, est passionné par la photographie et l'informatique. Depuis son plus jeune âge, Jolan a cultivé un intérêt profond pour capturer la beauté du monde qui l'entoure à travers son objectif, tout en se plongeant dans l'univers technologique.\n\n"
                            "En parallèle de sa passion pour la photographie, Jolan a fondé son entreprise, https://assistance-it.ch/, qui offre divers services informatiques tels que :\n\n"
                            "- Conseil informatique\n"
                            "- Assistance réseau\n"
                            "- Réseaux domestiques\n"
                            "- Réparations d'ordinateurs\n"
                            "- Récupération de données\n"
                            "- Sauvegarde et restauration de données\n\n"
                            "Avec un sens aigu du détail et une volonté d'aider les autres, Jolan s'efforce non seulement de capturer les instants précieux avec sa caméra, mais aussi de rendre la technologie plus accessible et fiable pour ses clients. Installé en Suisse, il partage son temps entre ses passions et son entreprise florissante, toujours avec l'envie d'apprendre et de se perfectionner.",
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

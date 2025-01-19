import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../widgets/responsive_scaffold.dart';

/// Page de contact de l'application.
///
/// Cette page permet d'afficher les informations de contact de l'application,
/// y compris le nom de l'étudiant, l'adresse et un bouton pour ouvrir la
/// localisation dans Google Maps.
class ContactPage extends StatelessWidget {
  /// Constructeur par défaut de [ContactPage].
  const ContactPage({super.key});

  /// Ouvre Google Maps à l'adresse spécifiée.
  ///
  /// Utilise le package `url_launcher` pour ouvrir l'application Google Maps
  /// ou le navigateur avec la localisation de l'adresse.
  ///
  /// Si le lien ne peut pas être ouvert, une exception est levée.
  Future<void> _launchGoogleMaps() async {
    final Uri url = Uri.parse(
        "https://www.google.com/maps/place/Assistance+IT/@46.9199796,6.8063591,17z/data=!3m1!4b1!4m6!3m5!1s0x478de141867520f3:0x5732293dad93888b!8m2!3d46.9199796!4d6.8063591!16s%2Fg%2F11pyp3sg8f?entry=ttu&g_ep=EgoyMDI0MTExOS4yIKXMDSoASAFQAw%3D%3D");
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw 'Impossible d\'ouvrir le lien $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    return ResponsiveScaffold(
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: SingleChildScrollView(
            child: LayoutBuilder(
              builder: (context, constraints) {
                // Affichage pour les grands écrans.
                if (constraints.maxWidth > 600) {
                  return _buildLargeScreenLayout(context);
                } else {
                  // Affichage pour les petits écrans.
                  return _buildSmallScreenLayout(context);
                }
              },
            ),
          ),
        ),
      ),
    );
  }

  /// Construit la disposition pour les grands écrans.
  ///
  /// Affiche les informations de contact dans une rangée avec une image et des
  /// détails alignés horizontalement.
  Widget _buildLargeScreenLayout(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Flexible(
          flex: 1,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Titre "Contact"
              Text(
                'Contact',
                style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                      color: Colors.grey[800],
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 20),
              // Texte d'introduction
              const Text(
                "Une question ? N'hésitez pas, on en discute.",
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 40),
              // Nom et coordonnées
              _buildContactDetails(context),
            ],
          ),
        ),
      ],
    );
  }

  /// Construit la disposition pour les petits écrans.
  ///
  /// Affiche les informations de contact dans une colonne.
  Widget _buildSmallScreenLayout(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Titre "Contact"
        Text(
          'Contact',
          style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                color: Colors.grey[800],
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 20),
        // Texte d'introduction
        const Text(
          "Une question ? N'hésitez pas, on en discute.",
          style: TextStyle(
            fontSize: 18,
            color: Colors.grey,
          ),
        ),
        const SizedBox(height: 40),
        // Nom et coordonnées
        _buildContactDetails(context),
      ],
    );
  }

  /// Construit le widget des détails de contact.
  ///
  /// Inclut le nom, le numéro de téléphone, l'adresse et un bouton pour ouvrir
  /// Google Maps.
  Widget _buildContactDetails(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Nom de l'étudiant
        Text(
          'Jolan Aklin',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 10),
        // Numéro de téléphone
        const Text(
          '+41 76 521 37 02',
          style: TextStyle(fontSize: 16),
        ),
        const SizedBox(height: 10),
        // Adresse
        const Text(
          'Chemin des Maladières 22\n2022 Bevaix, Neuchâtel',
          style: TextStyle(fontSize: 16),
        ),
        const SizedBox(height: 20),
        // Bouton pour ouvrir Google Maps
        ElevatedButton.icon(
          onPressed: _launchGoogleMaps,
          icon: const Icon(Icons.map),
          label: const Text('Voir sur Google Maps'),
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 10,
            ),
            textStyle: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}

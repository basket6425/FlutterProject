import 'package:flutter/material.dart';
import '../widgets/bird_carousel.dart'; 
import '../widgets/responsive_scaffold.dart'; 

/// Page d'accueil de l'application.
/// 
/// Cette page présente une introduction au thème des oiseaux, un carrousel
/// d'images, et un footer contenant des informations sur l'étudiant et l'école.
class HomePage extends StatelessWidget {
  /// Constructeur par défaut de la page [HomePage].
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveScaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              /// Titre de la page.
              const Text(
                'Bienvenue dans le monde des oiseaux',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),

              /// Carrousel principal affichant les oiseaux.
              BirdCarousel(),
              const SizedBox(height: 10),

              /// Footer avec les informations sur l'étudiant et l'école.
              const _HomePageFooter(),
            ],
          ),
        ),
      ),
    );
  }
}

/// Footer affiché sur la page d'accueil.
/// 
/// Le footer s'adapte à la taille de l'écran :
/// - Sur mobile, les informations sont affichées en colonne.
/// - Sur grand écran, elles sont affichées sur une ligne.
class _HomePageFooter extends StatelessWidget {
  /// Constructeur par défaut de [_HomePageFooter].
  const _HomePageFooter();

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    // Définit un breakpoint pour basculer entre les versions mobile et grand écran.
    const double mobileBreakpoint = 600;

    if (screenWidth < mobileBreakpoint) {
      // Version mobile
      return _buildMobileFooter();
    } else {
      // Version grand écran
      return _buildLargeFooter();
    }
  }

  /// Footer adapté aux petits écrans (mobile).
  Widget _buildMobileFooter() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20),
      alignment: Alignment.center,
      child: Column(
        children: [
          /// Nom de l'étudiant.
          const Text(
            'Nom de l’étudiant : Julien Annen',
            style: TextStyle(
              color: Colors.black87,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 8),

          /// Logo et nom de l'école alignés en rangée.
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'assets/images/logo.png',
                height: 40,
              ),
              const SizedBox(width: 10),
              const Text(
                'HE-Arc Ingénierie',
                style: TextStyle(
                  color: Colors.black87,
                  fontSize: 16,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),

          /// Mention des droits réservés.
          const Text(
            'Tous droits réservés',
            style: TextStyle(
              color: Colors.black87,
              fontSize: 14,
              fontStyle: FontStyle.italic,
            ),
          ),
        ],
      ),
    );
  }

  /// Footer adapté aux grands écrans (PC, tablette).
  Widget _buildLargeFooter() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20),
      alignment: Alignment.center,
      child: Column(
        children: [
          /// Nom de l'étudiant.
          const Text(
            'Nom de l’étudiant : Julien Annen',
            style: TextStyle(
              color: Colors.black87,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 8),

          /// Logo, nom de l'école et mention des droits réservés alignés en rangée.
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'assets/images/logo.png',
                height: 40,
              ),
              const SizedBox(width: 20),
              const Text(
                'HE-Arc Ingénierie',
                style: TextStyle(
                  color: Colors.black87,
                  fontSize: 16,
                ),
              ),
              const SizedBox(width: 20),
              const Text(
                'Tous droits réservés',
                style: TextStyle(
                  color: Colors.black87,
                  fontSize: 14,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

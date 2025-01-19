import 'package:flutter/material.dart';
import 'nav_bar.dart';

/// Un scaffold réactif qui adapte la navigation en fonction de la taille de l'écran.
///
/// Cette classe utilise `LayoutBuilder` pour déterminer si l'interface doit afficher :
/// - Une barre de navigation horizontale (grand écran),
/// - Ou un tiroir de navigation (écrans mobiles et tablettes).
///
/// - [body] : Le contenu principal de la page à afficher.
class ResponsiveScaffold extends StatelessWidget {
  /// Contenu principal de la page.
  final Widget body;

  /// Constructeur pour initialiser le contenu principal du scaffold.
  const ResponsiveScaffold({required this.body, super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Détermine la taille de l'écran
        bool isMobile = constraints.maxWidth < 600; // Écran mobile
        bool isTablet = constraints.maxWidth >= 600 && constraints.maxWidth < 1050; // Tablette

        return Scaffold(
          // AppBar avec ou sans boutons en fonction de la taille de l'écran
          appBar: AppBar(
            automaticallyImplyLeading: isMobile || isTablet, // Affiche l'icône du menu si mobile ou tablette
            backgroundColor: const Color.fromARGB(255, 190, 175, 30), // Couleur personnalisée pour l'AppBar
            actions: (isMobile || isTablet) ? null : buildNavBarActions(context), // Actions pour grand écran
          ),
          // Menu hamburger uniquement pour mobile et tablette
          drawer: (isMobile || isTablet) ? buildDrawer(context) : null,
          // Contenu principal
          body: body,
        );
      },
    );
  }
}

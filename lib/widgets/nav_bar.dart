import 'package:flutter/material.dart';

/// Génère une liste de boutons pour la barre de navigation principale.
///
/// Chaque bouton redirige l'utilisateur vers une page spécifique de l'application.
///
/// - [context] : Le contexte actuel de l'application.
/// - Retourne une liste de widgets (boutons de navigation).
List<Widget> buildNavBarActions(BuildContext context) {
  return [
    // Bouton pour la page d'accueil
    Expanded(
      child: TextButton(
        onPressed: () => Navigator.pushReplacementNamed(context, '/'),
        child: const Center(
          child: Text(
            'Accueil',
            style: TextStyle(color: Colors.white, fontSize: 18),
          ),
        ),
      ),
    ),
    // Bouton pour la galerie de photos
    Expanded(
      child: TextButton(
        onPressed: () => Navigator.pushReplacementNamed(context, '/gallery'),
        child: const Center(
          child: Text(
            'Galerie photos',
            style: TextStyle(color: Colors.white, fontSize: 18),
          ),
        ),
      ),
    ),
    // Bouton pour les événements
    Expanded(
      child: TextButton(
        onPressed: () => Navigator.pushReplacementNamed(context, '/events'),
        child: const Center(
          child: Text(
            'Événements',
            style: TextStyle(color: Colors.white, fontSize: 18),
          ),
        ),
      ),
    ),
    // Bouton pour la page du photographe
    Expanded(
      child: TextButton(
        onPressed: () => Navigator.pushReplacementNamed(context, '/photographer'),
        child: const Center(
          child: Text(
            'Photographe',
            style: TextStyle(color: Colors.white, fontSize: 18),
          ),
        ),
      ),
    ),
    // Bouton pour le quiz
    Expanded(
      child: TextButton(
        onPressed: () => Navigator.pushReplacementNamed(context, '/quiz'),
        child: const Center(
          child: Text(
            'Quizz',
            style: TextStyle(color: Colors.white, fontSize: 18),
          ),
        ),
      ),
    ),
    // Bouton pour la capture photo
    Expanded(
      child: TextButton(
        onPressed: () => Navigator.pushReplacementNamed(context, '/capturePhoto'),
        child: const Center(
          child: Text(
            'Capture',
            style: TextStyle(color: Colors.white, fontSize: 18),
          ),
        ),
      ),
    ),
    // Bouton pour la page de contact
    Expanded(
      child: TextButton(
        onPressed: () => Navigator.pushReplacementNamed(context, '/contact'),
        child: const Center(
          child: Text(
            'Contact',
            style: TextStyle(color: Colors.white, fontSize: 18),
          ),
        ),
      ),
    ),
  ];
}

/// Génère un tiroir de navigation pour la navigation latérale.
///
/// - [context] : Le contexte actuel de l'application.
/// - Retourne un widget [Drawer] contenant des options de navigation.
Drawer buildDrawer(BuildContext context) {
  return Drawer(
    child: ListView(
      padding: EdgeInsets.zero,
      children: [
        // En-tête du menu
        DrawerHeader(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/oiseau1.webp'),
              fit: BoxFit.cover,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
          ),
        ),
        // Liste des éléments du menu
        ListTile(
          title: const Text('Accueil'),
          onTap: () => Navigator.pushReplacementNamed(context, '/'),
        ),
        ListTile(
          title: const Text('Galerie photos'),
          onTap: () => Navigator.pushReplacementNamed(context, '/gallery'),
        ),
        ListTile(
          title: const Text('Événements'),
          onTap: () => Navigator.pushReplacementNamed(context, '/events'),
        ),
        ListTile(
          title: const Text('Photographe'),
          onTap: () => Navigator.pushReplacementNamed(context, '/photographer'),
        ),
        ListTile(
          title: const Text('Quizz'),
          onTap: () => Navigator.pushReplacementNamed(context, '/quiz'),
        ),
        ListTile(
          title: const Text('Capture'),
          onTap: () => Navigator.pushReplacementNamed(context, '/capturePhoto'),
        ),
        ListTile(
          title: const Text('Contact'),
          onTap: () => Navigator.pushReplacementNamed(context, '/contact'),
        ),
      ],
    ),
  );
}

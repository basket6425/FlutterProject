import 'package:flutter/material.dart';

/// Widget représentant une catégorie d'oiseaux.
///
/// Ce widget est utilisé pour afficher un conteneur cliquable représentant une catégorie.
/// Il inclut une image et un nom, et exécute une action lorsqu'il est cliqué.
class BirdCategoryWidget extends StatelessWidget {
  /// Nom de la catégorie d'oiseaux.
  final String name;

  /// Chemin ou URL de l'image représentant la catégorie.
  final String image;

  /// Fonction callback à exécuter lorsqu'on clique sur le widget.
  final VoidCallback onTap;

  /// Constructeur pour [BirdCategoryWidget].
  ///
  /// [name] est le nom de la catégorie.
  /// [image] est le chemin ou l'URL de l'image associée.
  /// [onTap] est la fonction qui sera exécutée lors d'un clic.
  const BirdCategoryWidget({
    required this.name,
    required this.image,
    required this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      // Exécute la fonction [onTap] lorsqu'on clique sur le widget.
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 130, 155, 38), 
          borderRadius: BorderRadius.circular(10), 
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              // Affiche l'image de la catégorie.
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(
                  image,
                  fit: BoxFit.cover, // Adapte l'image pour couvrir l'espace.
                  width: double.infinity,
                  height: double.infinity,
                  errorBuilder: (context, error, stackTrace) {
                    // Icône par défaut si l'image ne peut pas être chargée.
                    return const Icon(Icons.image_not_supported, size: 50);
                  },
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              name,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.white, 
              ),
            ),
          ],
        ),
      ),
    );
  }
}

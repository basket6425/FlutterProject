import 'package:flutter/material.dart';

/// Widget représentant un oiseau.
///
/// Ce widget affiche une image et le nom d'un oiseau.
/// Il est conçu pour être utilisé dans une grille ou une liste.
class BirdWidget extends StatelessWidget {
  /// Nom de l'oiseau.
  final String name;

  /// Chemin ou URL de l'image de l'oiseau.
  final String image;

  /// Constructeur pour [BirdWidget].
  ///
  /// [name] représente le nom de l'oiseau.
  /// [image] est le chemin ou l'URL de l'image associée à l'oiseau.
  const BirdWidget({super.key, required this.name, required this.image});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      // Permet de définir une action lorsqu'on clique sur le widget.
      onTap: () {
        // Action personnalisable en appuyant sur un oiseau.
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10.0), 
          color: const Color.fromARGB(255, 190, 175, 30), 
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              // Affiche l'image de l'oiseau avec des coins arrondis.
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10.0),
                child: Image.asset(
                  image,
                  fit: BoxFit.cover, 
                  width: double.infinity,
                  // Affiche une icône par défaut si l'image ne peut pas être chargée.
                  errorBuilder: (context, error, stackTrace) {
                    return const Center(
                      child: Icon(Icons.image_not_supported, size: 50),
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 8.0),
            Text(
              name,
              textAlign: TextAlign.center, 
              style: const TextStyle(
                fontSize: 16.0, 
                fontWeight: FontWeight.bold, 
              ),
            ),
          ],
        ),
      ),
    );
  }
}

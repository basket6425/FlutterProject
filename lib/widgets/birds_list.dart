import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

/// Widget affichant une liste d'oiseaux sous forme de grille.
///
/// Les données des oiseaux sont récupérées depuis une base de données Firestore.
class BirdsList extends StatefulWidget {
  /// Constructeur pour le widget [BirdsList].
  const BirdsList({super.key});

  @override
  BirdsListState createState() => BirdsListState();
}

/// État associé au widget [BirdsList].
///
/// Gère la récupération des données des oiseaux depuis Firestore et leur affichage.
class BirdsListState extends State<BirdsList> {
  /// Liste des données des oiseaux (nom et chemin d'image).
  List<Map<String, dynamic>> birdsData = [];

  /// Indique si les données sont en cours de chargement.
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    // Récupère les données des oiseaux au démarrage.
    getBirdsData();
  }

  /// Récupère les données des oiseaux depuis Firestore.
  ///
  /// Les documents sont extraits de la collection "Birds".
  /// Chaque document est transformé en un `Map` contenant le nom et le chemin de l'image.
  Future<void> getBirdsData() async {
    try {
      CollectionReference birdsCollection =
          FirebaseFirestore.instance.collection('Birds');
      QuerySnapshot querySnapshot = await birdsCollection.get();

      List<Map<String, dynamic>> data = querySnapshot.docs.map((doc) {
        return {
          'name': doc['name'] as String? ?? "Unknown Bird",
          'imagePath': doc['imagePath'] as String? ?? "",
        };
      }).toList();

      // Met à jour l'état avec les données récupérées.
      setState(() {
        birdsData = data;
        isLoading = false;
      });
    } catch (e) {
      // Si une erreur survient, arrête le chargement.
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // Affiche un indicateur de chargement si les données ne sont pas encore prêtes.
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    // Affiche un message si aucune donnée n'est disponible.
    if (birdsData.isEmpty) {
      return const Center(child: Text("No birds found in the database."));
    }

    // Affiche les données des oiseaux sous forme de grille.
    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, // Deux colonnes dans la grille.
        crossAxisSpacing: 10, // Espacement horizontal entre les éléments.
        mainAxisSpacing: 10, // Espacement vertical entre les éléments.
      ),
      itemCount: birdsData.length,
      itemBuilder: (context, index) {
        final bird = birdsData[index];
        return Card(
          child: Column(
            children: [
              // Affiche l'image de l'oiseau si elle est disponible.
              bird['imagePath'].isNotEmpty
                  ? Image.asset(
                      bird['imagePath'],
                      height: 120,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      // Affiche une icône si l'image ne peut pas être chargée.
                      errorBuilder: (context, error, stackTrace) =>
                          const Icon(Icons.image_not_supported),
                    )
                  : const Icon(Icons.image_not_supported, size: 80),
              const SizedBox(height: 10),
              // Affiche le nom de l'oiseau.
              Text(
                bird['name'],
                style: const TextStyle(fontSize: 16),
              ),
            ],
          ),
        );
      },
    );
  }
}

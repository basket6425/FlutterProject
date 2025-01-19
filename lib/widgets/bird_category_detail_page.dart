import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../widgets/bird_widget.dart';
import '../widgets/responsive_scaffold.dart';

/// Page de détail pour une catégorie d'oiseaux.
///
/// Cette page affiche les oiseaux appartenant à une catégorie spécifique.
/// Les données sont récupérées depuis Firestore.
class BirdCategoryDetailPage extends StatefulWidget {
  /// Nom de la catégorie d'oiseaux à afficher.
  final String categoryName;

  /// Constructeur pour [BirdCategoryDetailPage].
  const BirdCategoryDetailPage({super.key, required this.categoryName});

  @override
  // ignore: library_private_types_in_public_api
  _BirdCategoryDetailPageState createState() => _BirdCategoryDetailPageState();
}

/// État associé à la [BirdCategoryDetailPage].
///
/// Gère le chargement des données depuis Firestore et l'affichage des oiseaux.
class _BirdCategoryDetailPageState extends State<BirdCategoryDetailPage> {
  /// Indique si les données sont en cours de chargement.
  bool isLoading = true;

  /// Liste des oiseaux de la catégorie, contenant leur nom et leur image.
  List<Map<String, String>> birdsList = [];

  @override
  void initState() {
    super.initState();
    getBirds();
  }

  /// Récupère les oiseaux appartenant à la catégorie sélectionnée depuis Firestore.
  Future<void> getBirds() async {
    try {
      // Accède à la collection "Birds" dans Firestore.
      CollectionReference birdsCollection =
          FirebaseFirestore.instance.collection('Birds');
      CollectionReference categoryCollection =
          birdsCollection.doc('qX5cDU4LIX8oq3uSR89e').collection(widget.categoryName);

      // Récupère les documents dans la sous-collection de la catégorie.
      QuerySnapshot birdDocsSnapshot = await categoryCollection.get();

      // Transforme les documents en une liste de maps contenant le nom et l'image.
      List<Map<String, String>> birds = birdDocsSnapshot.docs.map((doc) {
        String name = doc.get('name') ?? "Nom inconnu";
        String link = doc.get('link') ?? "";
        return {
          'name': name,
          'image': link,
        };
      }).toList();

      // Met à jour l'état avec les données récupérées.
      setState(() {
        birdsList = birds;
        isLoading = false;
      });
    } catch (e) {
      debugPrint("Erreur lors de la récupération des oiseaux : $e");
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return ResponsiveScaffold(
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    if (birdsList.isEmpty) {
      return ResponsiveScaffold(
        body: const Center(child: Text("Aucun oiseau trouvé dans cette catégorie.")),
      );
    }

    // Détermine le nombre de colonnes en fonction de la taille de l'écran.
    double screenWidth = MediaQuery.of(context).size.width;
    int crossAxisCount;
    if (screenWidth < 600) {
      crossAxisCount = 1; // Téléphones : 1 élément par ligne.
    } else if (screenWidth < 900) {
      crossAxisCount = 2; // Tablettes : 2 éléments par ligne.
    } else {
      crossAxisCount = 3; // Grands écrans : 3 éléments par ligne.
    }

    return ResponsiveScaffold(
      body: Container(
        color: const Color.fromARGB(255, 255, 255, 255), // Couleur de fond.
        padding: const EdgeInsets.all(5.0),
        child: Column(
          children: [
            // Titre de la catégorie avec un bouton "retour".
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                ),
                const SizedBox(width: 5),
                Text(
                  widget.categoryName,
                  style: TextStyle(
                    fontSize: screenWidth < 600 ? 16 : 20,
                    fontWeight: FontWeight.bold,
                    color: const Color.fromARGB(255, 0, 0, 0),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 5),

            // Grille des oiseaux.
            Expanded(
              child: GridView.builder(
                itemCount: birdsList.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 1,
                ),
                itemBuilder: (context, index) {
                  var bird = birdsList[index];
                  return BirdWidget(
                    name: bird['name']!,
                    image: bird['image']!,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

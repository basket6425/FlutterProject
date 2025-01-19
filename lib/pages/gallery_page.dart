import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../widgets/bird_category_widget.dart';
import '../widgets/bird_category_detail_page.dart';
import '../widgets/responsive_scaffold.dart';

/// Page présentant une galerie des différentes catégories d'oiseaux.
///
/// Les catégories sont récupérées depuis une base de données Firebase Firestore.
/// Chaque catégorie est représentée par un widget cliquable [BirdCategoryWidget].
class GalleryPage extends StatefulWidget {
  /// Constructeur par défaut de [GalleryPage].
  const GalleryPage({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _GalleryPageState createState() => _GalleryPageState();
}

/// État associé à la [GalleryPage].
///
/// Cet état gère le chargement des catégories d'oiseaux depuis Firestore,
/// ainsi que l'affichage dynamique des catégories dans une grille responsive.
class _GalleryPageState extends State<GalleryPage> {
  /// Indique si les données sont en cours de chargement.
  bool isLoading = true;

  /// Liste des catégories d'oiseaux, chacune contenant un nom et une image.
  List<Map<String, String>> birdCategories = [];

  @override
  void initState() {
    super.initState();
    getBirdCategories();
  }

  /// Récupère les catégories d'oiseaux depuis Firestore.
  ///
  /// Chaque catégorie est associée à une sous-collection dans Firestore,
  /// et une image représentative est extraite.
  Future<void> getBirdCategories() async {
    try {
      // Accède à la collection "Birds" dans Firestore
      CollectionReference birdsCollection =
          FirebaseFirestore.instance.collection('Birds');

      // Récupère le document principal contenant les sous-collections
      DocumentSnapshot birdDocument =
          await birdsCollection.doc('qX5cDU4LIX8oq3uSR89e').get();

      if (!birdDocument.exists) {
        setState(() {
          isLoading = false;
        });
        return;
      }

      // Liste des sous-collections représentant les catégories
      var subCollections = [
        'Corvidés et étourneaux',
        'Oiseaux Aquatiques',
        'Oiseaux de Proie',
        'Petits Passereaux',
        'Pics et Autres Espèces Particulières',
        'Pigeon et Tourterelles'
      ];

      List<Map<String, String>> categories = [];

      // Parcours chaque sous-collection pour récupérer la première image
      for (String categoryName in subCollections) {
        CollectionReference subCollection =
            birdsCollection.doc('qX5cDU4LIX8oq3uSR89e').collection(categoryName);
        QuerySnapshot birdDocsSnapshot =
            await subCollection.limit(1).get(); // Récupère la première image

        if (birdDocsSnapshot.docs.isNotEmpty) {
          var birdDoc = birdDocsSnapshot.docs.first;
          String? representativeImage = birdDoc.get('link');

          categories.add({
            'name': categoryName,
            'image': representativeImage.toString(),
          });
        }
      }

      // Mise à jour de l'état avec les catégories récupérées
      setState(() {
        birdCategories = categories;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      // Affiche un indicateur de chargement pendant la récupération des données
      return ResponsiveScaffold(
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    if (birdCategories.isEmpty) {
      // Message si aucune catégorie n'est trouvée
      return ResponsiveScaffold(
        body: const Center(child: Text("Aucune catégorie d'oiseaux trouvée.")),
      );
    }

    // Détermine le nombre de colonnes en fonction de la largeur de l'écran
    double screenWidth = MediaQuery.of(context).size.width;
    int crossAxisCount;
    if (screenWidth < 600) {
      crossAxisCount = 1; // Pour les petits écrans : 1 élément par ligne
    } else if (screenWidth < 900) {
      crossAxisCount = 2; // Pour les écrans moyens : 2 éléments par ligne
    } else {
      crossAxisCount = 3; // Pour les grands écrans : 3 éléments par ligne
    }

    // Affichage de la grille des catégories
    return ResponsiveScaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.builder(
          itemCount: birdCategories.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 1,
          ),
          itemBuilder: (context, index) {
            var category = birdCategories[index];
            return BirdCategoryWidget(
              name: category['name']!,
              image: category['image']!,
              onTap: () {
                // Navigue vers la page de détail de la catégorie
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        BirdCategoryDetailPage(categoryName: category['name']!),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}

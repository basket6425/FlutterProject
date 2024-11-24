import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../widgets/bird_category_widget.dart';
import '../widgets/bird_category_detail_page.dart';
import '../widgets/responsive_scaffold.dart'; 

class GalleryPage extends StatefulWidget {
  const GalleryPage({super.key});

  @override
  _GalleryPageState createState() => _GalleryPageState();
}

class _GalleryPageState extends State<GalleryPage> {
  bool isLoading = true;
  List<Map<String, String>> birdCategories = [];

  @override
  void initState() {
    super.initState();
    getBirdCategories();
  }

  Future<void> getBirdCategories() async {
    try {
      // Accéder à la collection 'Birds'
      CollectionReference birdsCollection = FirebaseFirestore.instance.collection('Birds');
      DocumentSnapshot birdDocument = await birdsCollection.doc('qX5cDU4LIX8oq3uSR89e').get();

      if (!birdDocument.exists) {
        print("Le document spécifié n'existe pas.");
        setState(() {
          isLoading = false;
        });
        return;
      }

      var subCollections = ['Corvidés et Étourneaux', 'Oiseaux Aquatiques', 'Oiseaux de Proie', 'Petits Passereaux', 'Pics et Autres Espèces Particulières', 'Pigeon et Tourterelles'];

      List<Map<String, String>> categories = [];

      // Parcourt chaque sous-collection pour récupérer le premier oiseau
      for (String categoryName in subCollections) {
        CollectionReference subCollection = birdsCollection.doc('qX5cDU4LIX8oq3uSR89e').collection(categoryName);
        QuerySnapshot birdDocsSnapshot = await subCollection.limit(1).get(); // limite à 1 pour récupérer la première image

        if (birdDocsSnapshot.docs.isNotEmpty) {
          var birdDoc = birdDocsSnapshot.docs.first;
          String? representativeImage = birdDoc.get('link');

          categories.add({
            'name': categoryName,
            'image': representativeImage.toString(),
          });
        } else {
          print('La sous-collection $categoryName est vide.');
        }
      }

      setState(() {
        birdCategories = categories;
        isLoading = false;
      });

      if (birdCategories.isEmpty) {
        print("Aucune catégorie trouvée. Vérifiez la structure de la base de données.");
      } else {
        print("Catégories récupérées : $birdCategories");
      }
    } catch (e) {
      print("Erreur lors de la récupération des catégories d'oiseaux : $e");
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

    if (birdCategories.isEmpty) {
      return ResponsiveScaffold(
        body: const Center(child: Text("Aucune catégorie d'oiseaux trouvée.")),
      );
    }

    double screenWidth = MediaQuery.of(context).size.width;
    int crossAxisCount;
    if (screenWidth < 600) {
      crossAxisCount = 1; // Taille téléphone : 1 élément par ligne
    } else if (screenWidth < 900) {
      crossAxisCount = 2; // Taille tablette : 2 éléments par ligne
    } else {
      crossAxisCount = 3; // Taille grand écran : 3 éléments par ligne
    }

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
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => BirdCategoryDetailPage(categoryName: category['name']!),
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

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../widgets/bird_widget.dart'; 
import '../widgets/responsive_scaffold.dart'; 

class BirdCategoryDetailPage extends StatefulWidget {
  final String categoryName;

  const BirdCategoryDetailPage({super.key, required this.categoryName});

  @override
  _BirdCategoryDetailPageState createState() => _BirdCategoryDetailPageState();
}

class _BirdCategoryDetailPageState extends State<BirdCategoryDetailPage> {
  bool isLoading = true;
  List<Map<String, String>> birdsList = [];

  @override
  void initState() {
    super.initState();
    getBirds();
  }

  Future<void> getBirds() async {
    try {
      CollectionReference birdsCollection = FirebaseFirestore.instance.collection('Birds');
      CollectionReference categoryCollection = birdsCollection.doc('qX5cDU4LIX8oq3uSR89e').collection(widget.categoryName);

      QuerySnapshot birdDocsSnapshot = await categoryCollection.get();

      List<Map<String, String>> birds = birdDocsSnapshot.docs.map((doc) {
        String name = doc.get('name') ?? "Nom inconnu";
        String link = doc.get('link') ?? "";
        return {
          'name': name,
          'image': link,
        };
      }).toList();

      setState(() {
        birdsList = birds;
        isLoading = false;
      });
    } catch (e) {
      print("Erreur lors de la récupération des oiseaux de la catégorie ${widget.categoryName} : $e");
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
    );
  }
}

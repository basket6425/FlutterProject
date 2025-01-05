import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../widgets/bird_widget.dart'; 
import '../widgets/responsive_scaffold.dart'; 

class BirdCategoryDetailPage extends StatefulWidget {
  final String categoryName;

  const BirdCategoryDetailPage({super.key, required this.categoryName});

  @override
  // ignore: library_private_types_in_public_api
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
  body: Container(
    color: Color.fromARGB(255, 255, 255, 255),
    padding: const EdgeInsets.all(5.0),
    child: Column(
      children: [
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
                color: Color.fromARGB(255, 0, 0, 0), 
              ),
            ),
          ],
        ),
        const SizedBox(height: 5),
        // Affichage des oiseaux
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
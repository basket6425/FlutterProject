import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'dart:async';

class BirdCarousel extends StatefulWidget {
  const BirdCarousel({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _BirdCarouselState createState() => _BirdCarouselState();
}

class _BirdCarouselState extends State<BirdCarousel> {
  List<String> birdImages = [];
  bool isLoading = true;
  final PageController _pageController = PageController();

  @override
  void initState() {
    super.initState();
    getBirdImages();
    // Auto slide
    Timer.periodic(const Duration(seconds: 4), (Timer timer) {
      if (_pageController.hasClients) {
        int nextPage = (_pageController.page!.toInt() + 1) % birdImages.length;
        _pageController.animateToPage(
          nextPage,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeIn,
        );
      }
    });
  }

Future<void> getBirdImages() async {
  try {
    CollectionReference birdsCollection = FirebaseFirestore.instance.collection('Birds');
    QuerySnapshot categoriesSnapshot = await birdsCollection.get();

    List<String> images = [];

    // Parcours chaque document dans la collection "Birds"
    for (var categoryDoc in categoriesSnapshot.docs) {
      String categoryId = categoryDoc.id;

      CollectionReference categoryCollection = birdsCollection.doc(categoryId).collection('Oiseaux de Proie');
      QuerySnapshot birdsSnapshot = await categoryCollection.get();

      // Ajoute les images à la liste
      for (var birdDoc in birdsSnapshot.docs) {
        String? link = birdDoc.get('link') as String?;
        if (link != null && link.isNotEmpty) {
          images.add(link);
        }
      }
    }

    // Mettre à jour l'état avec les images récupérées
    setState(() {
      birdImages = images;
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
      return const Center(child: CircularProgressIndicator());
    }

    if (birdImages.isEmpty) {
      return const Center(child: Text("Aucune image trouvée dans la base de données."));
    }

      final double screenWidth = MediaQuery.of(context).size.width;
  final double screenHeight = MediaQuery.of(context).size.height;

      final double containerHeight = screenWidth < 600
      ? screenHeight * 0.6 // Téléphone
      : screenHeight * 0.7; // Grand écran

    return Column(
      children: [
        SizedBox(
          height: containerHeight,
          child: PageView.builder(
            controller: _pageController,
            itemCount: birdImages.length,
            itemBuilder: (context, index) {
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 10.0),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10.0),
                  color: Colors.grey[300],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10.0),
                  child: Image.asset(
                    birdImages[index],
                    fit: BoxFit.cover,
                    width: double.infinity,
                    height: containerHeight,
                    errorBuilder: (context, error, stackTrace) {
                      return const Center(child: Icon(Icons.image_not_supported, size: 50));
                    },
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 10),
        SmoothPageIndicator(
          controller: _pageController,
          count: birdImages.length,
          effect: const WormEffect(
            dotHeight: 8.0,
            dotWidth: 8.0,
            activeDotColor: Colors.blue,
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
}

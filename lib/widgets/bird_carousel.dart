import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'dart:async';

/// Un carrousel d'images représentant des oiseaux.
///
/// Ce widget affiche un carrousel d'images récupérées depuis Firestore.
/// Il permet un défilement automatique et inclut un indicateur de page.
class BirdCarousel extends StatefulWidget {
  /// Constructeur pour le widget [BirdCarousel].
  const BirdCarousel({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _BirdCarouselState createState() => _BirdCarouselState();
}

class _BirdCarouselState extends State<BirdCarousel> {
  /// Liste des URLs des images des oiseaux.
  List<String> birdImages = [];

  /// Indique si les données sont en cours de chargement.
  bool isLoading = true;

  /// Contrôleur pour gérer le défilement du carrousel.
  final PageController _pageController = PageController();

  @override
  void initState() {
    super.initState();
    getBirdImages();
    // Mise en place du défilement automatique
    Timer.periodic(const Duration(seconds: 4), (Timer timer) {
      if (_pageController.hasClients && birdImages.isNotEmpty) {
        int nextPage = (_pageController.page!.toInt() + 1) % birdImages.length;
        _pageController.animateToPage(
          nextPage,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeIn,
        );
      }
    });
  }

  /// Récupère les images des oiseaux depuis Firestore.
  Future<void> getBirdImages() async {
    try {
      // Accède à la collection "Birds" dans Firestore.
      CollectionReference birdsCollection =
          FirebaseFirestore.instance.collection('Birds');
      QuerySnapshot categoriesSnapshot = await birdsCollection.get();

      List<String> images = [];

      // Parcours chaque document de la collection "Birds".
      for (var categoryDoc in categoriesSnapshot.docs) {
        String categoryId = categoryDoc.id;

        CollectionReference categoryCollection =
            birdsCollection.doc(categoryId).collection('Oiseaux de Proie');
        QuerySnapshot birdsSnapshot = await categoryCollection.get();

        // Ajoute les liens d'images à la liste.
        for (var birdDoc in birdsSnapshot.docs) {
          String? link = birdDoc.get('link') as String?;
          if (link != null && link.isNotEmpty) {
            images.add(link);
          }
        }
      }

      // Met à jour l'état avec les images récupérées.
      setState(() {
        birdImages = images;
        isLoading = false;
      });
    } catch (e) {
      debugPrint("Erreur lors de la récupération des images : $e");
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

    // Dimensions dynamiques en fonction de la taille de l'écran.
    final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;

    final double containerHeight = screenWidth < 600
        ? screenHeight * 0.52 // Téléphone
        : screenHeight * 0.63; // Grand écran

    return Column(
      children: [
        // Carrousel d'images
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
                      return const Center(
                          child: Icon(Icons.image_not_supported, size: 50));
                    },
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 10),
        // Indicateur de page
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

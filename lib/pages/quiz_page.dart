import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../widgets/responsive_scaffold.dart';
import 'dart:math';

/// Représente la page Quiz où l'utilisateur doit deviner le nom d'un oiseau
/// affiché aléatoirement.
class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _QuizPageState createState() => _QuizPageState();
}

/// État associé à la [QuizPage].
/// Gère la logique pour afficher un oiseau aléatoire,
/// vérifier les réponses et donner du feedback.
class _QuizPageState extends State<QuizPage> {
  /// Indique si les données de l'oiseau sont en cours de chargement.
  bool isLoading = true;

  /// Nom de l'oiseau affiché.
  String birdName = '';

  /// Image de l'oiseau affiché.
  String birdImage = '';

  /// Réponse saisie par l'utilisateur.
  String userAnswer = '';

  /// Indique si une réponse a été validée.
  bool isAnswered = false;

  /// Message de feedback après validation de la réponse.
  String feedbackMessage = '';

  /// Couleur du texte de feedback (vert si correct, rouge sinon).
  Color feedbackColor = Colors.white;

  /// Contrôleur pour le champ de texte de la réponse utilisateur.
  final TextEditingController _answerController = TextEditingController();

  @override
  void initState() {
    super.initState();
    getRandomBird();
  }

  /// Récupère un oiseau aléatoire depuis Firebase Firestore.
  Future<void> getRandomBird() async {
    try {
      CollectionReference birdsCollection =
          FirebaseFirestore.instance.collection('Birds');
      DocumentSnapshot birdDocument =
          await birdsCollection.doc('qX5cDU4LIX8oq3uSR89e').get();

      if (!birdDocument.exists) {
        setState(() {
          isLoading = false;
        });
        return;
      }

      // Liste des catégories d'oiseaux.
      List<String> categories = [
        'Corvidés et étourneaux',
        'Oiseaux Aquatiques',
        'Oiseaux de Proie',
        'Petits Passereaux',
        'Pics et Autres Espèces Particulières',
        'Pigeon et Tourterelles',
      ];

      // Sélectionne une catégorie aléatoire.
      String randomCategory = categories[Random().nextInt(categories.length)];
      CollectionReference subCollection =
          birdsCollection.doc('qX5cDU4LIX8oq3uSR89e').collection(randomCategory);
      QuerySnapshot birdDocsSnapshot = await subCollection.get();

      if (birdDocsSnapshot.docs.isEmpty) {
        setState(() {
          isLoading = false;
        });
        return;
      }

      // Sélectionne un oiseau aléatoire dans la catégorie.
      var randomBirdDoc =
          birdDocsSnapshot.docs[Random().nextInt(birdDocsSnapshot.docs.length)];
      String? imageLink = randomBirdDoc.get('link');
      String? name = randomBirdDoc.get('name');

      setState(() {
        birdName = name ?? '';
        birdImage = imageLink ?? '';
        isLoading = false;
        isAnswered = false;
        feedbackMessage = '';
        feedbackColor = Colors.white;
        userAnswer = '';
        _answerController.clear();
      });
    } catch (e) {
      setState(() {
        isLoading = false;
      });
    }
  }

  /// Vérifie si la réponse de l'utilisateur est correcte
  /// et affiche le feedback approprié.
  void checkAnswer() {
    setState(() {
      isAnswered = true;
      if (userAnswer.toLowerCase() == birdName.toLowerCase()) {
        feedbackMessage = 'Bonne réponse !';
        feedbackColor = Colors.green;
      } else {
        feedbackMessage = 'Mauvaise réponse. Le nom correct est : $birdName';
        feedbackColor = Colors.red;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return ResponsiveScaffold(
      body: Container(
        color: const Color.fromARGB(221, 32, 32, 32), // Fond sombre.
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: isLoading
              ? const CircularProgressIndicator() // Affiche un chargement si les données ne sont pas prêtes.
              : SingleChildScrollView(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        "Quel est le nom de cet oiseau ?",
                        style: TextStyle(
                          fontSize: MediaQuery.of(context).size.width < 600
                              ? 20
                              : 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 20),
                      birdImage.isNotEmpty
                          ? ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Container(
                                color: Colors.grey[800],
                                child: LayoutBuilder(
                                  builder: (context, constraints) {
                                    double imageSize = min(
                                      MediaQuery.of(context).size.width * 0.8,
                                      300,
                                    );

                                    return Image.asset(
                                      birdImage,
                                      fit: BoxFit.cover,
                                      width: imageSize,
                                      height: imageSize,
                                      errorBuilder: (context, error, stackTrace) {
                                        return const Center(
                                          child: Icon(Icons.image_not_supported,
                                              size: 50, color: Colors.white),
                                        );
                                      },
                                    );
                                  },
                                ),
                              ),
                            )
                          : const Text(
                              'Image non disponible',
                              style: TextStyle(color: Colors.white),
                            ),
                      const SizedBox(height: 20),
                      // Champ de saisie pour la réponse utilisateur.
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.6,
                        child: TextField(
                          controller: _answerController,
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: Colors.grey[200],
                            hintText: 'Entrez votre réponse ici',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide.none,
                            ),
                          ),
                          style: const TextStyle(color: Colors.black87),
                          onChanged: (value) {
                            userAnswer = value;
                          },
                        ),
                      ),
                      const SizedBox(height: 20),
                      // Bouton pour valider la réponse.
                      ElevatedButton(
                        onPressed: checkAnswer,
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              const Color.fromARGB(255, 97, 133, 83),
                          foregroundColor: Colors.white,
                        ),
                        child: const Text("Valider la réponse"),
                      ),
                      if (isAnswered)
                        Padding(
                          padding: const EdgeInsets.only(top: 20),
                          child: Text(
                            feedbackMessage,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: feedbackColor,
                            ),
                          ),
                        ),
                      const SizedBox(height: 20),
                      // Bouton pour changer d'oiseau.
                      ElevatedButton(
                        onPressed: getRandomBird,
                        child: const Text("Passer à un autre oiseau"),
                      ),
                    ],
                  ),
                ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    // Libère le contrôleur de texte lorsque le widget est supprimé.
    _answerController.dispose();
    super.dispose();
  }
}

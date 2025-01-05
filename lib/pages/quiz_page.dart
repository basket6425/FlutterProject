import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../widgets/responsive_scaffold.dart';
import 'dart:math';

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _QuizPageState createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  bool isLoading = true;
  String birdName = '';
  String birdImage = '';
  String userAnswer = '';
  bool isAnswered = false;
  String feedbackMessage = '';
  Color feedbackColor = Colors.white;
  final TextEditingController _answerController = TextEditingController();

  @override
  void initState() {
    super.initState();
    getRandomBird();
  }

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

      List<String> categories = [
        'Corvidés et étourneaux',
        'Oiseaux Aquatiques',
        'Oiseaux de Proie',
        'Petits Passereaux',
        'Pics et Autres Espèces Particulières',
        'Pigeon et Tourterelles',
      ];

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
        color: const Color.fromARGB(221, 32, 32, 32),
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: isLoading
              ? const CircularProgressIndicator()
              : SingleChildScrollView(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        "Quel est le nom de cet oiseau ?",
                        style: TextStyle(
                          fontSize: MediaQuery.of(context).size.width < 600 ? 20 : 22,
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
                      ElevatedButton(
                        onPressed: checkAnswer,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color.fromARGB(255, 97, 133, 83),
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
    _answerController.dispose();
    super.dispose();
  }
}

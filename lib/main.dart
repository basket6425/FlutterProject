import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bird Gallery',
      theme: ThemeData(
        primarySwatch: Colors.grey,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const HomePage(),
        '/gallery': (context) => const GalleryPage(),
        '/events': (context) => const EventsPage(),
        '/photographer': (context) => const PhotographerPage(),
        '/quiz': (context) => const QuizPage(),
        '/contact': (context) => const ContactPage(),
      },
    );
  }
}

// Home Page avec la TabBar
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 6, // Nombre d'onglets
      child: Scaffold(
        appBar: AppBar(
          bottom: PreferredSize(
            preferredSize: Size.fromHeight(60), // Ajustez la hauteur de la TabBar ici
            child: Container(
              height: 50, // Hauteur de la TabBar
              child: TabBar(
                labelStyle: const TextStyle(fontSize: 16), // Taille de police pour l'onglet sélectionné
                unselectedLabelStyle: const TextStyle(fontSize: 14), // Taille de police pour les onglets non sélectionnés
                tabs: const [
                  Tab(icon: Icon(Icons.home), text: 'Home'),
                  Tab(icon: Icon(Icons.photo_library), text: 'Gallery'),
                  Tab(icon: Icon(Icons.event), text: 'Events'),
                  Tab(icon: Icon(Icons.person), text: 'Photographer'),
                  Tab(icon: Icon(Icons.quiz), text: 'Quiz'),
                  Tab(icon: Icon(Icons.contact_mail), text: 'Contact'),
                ],
              ),
            ),
          ),
          toolbarHeight: 0, // Hauteur de l'AppBar
        ),
        body: const TabBarView(
          children: [
            BirdsList(), // Accueil
            GalleryPage(),
            EventsPage(),
            PhotographerPage(),
            QuizPage(),
            ContactPage(),
          ],
        ),
      ),
    );
  }
}

// Widget pour récupérer et afficher les noms des oiseaux et les images
class BirdsList extends StatefulWidget {
  const BirdsList({super.key});

  @override
  _BirdsListState createState() => _BirdsListState();
}

class _BirdsListState extends State<BirdsList> {
  List<Map<String, dynamic>> birdsData = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    getBirdsData();
  }

  Future<void> getBirdsData() async {
    try {
      CollectionReference birdsCollection = FirebaseFirestore.instance.collection('Birds');
      QuerySnapshot querySnapshot = await birdsCollection.get();

      List<Map<String, dynamic>> data = querySnapshot.docs.map((doc) {
        return {
          'name': doc['name'] as String? ?? "Nom inconnu",
          'imagePath': doc['imagePath'] as String? ?? "",
        };
      }).toList();

      setState(() {
        birdsData = data;
        isLoading = false;
      });
    } catch (e) {
      print("Erreur lors de la récupération des données : $e");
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

    if (birdsData.isEmpty) {
      return const Center(child: Text("Aucun oiseau trouvé dans la base de données."));
    }

    return ListView.builder(
      itemCount: birdsData.length,
      itemBuilder: (context, index) {
        final bird = birdsData[index];
        final imagePath = bird['imagePath'];
        return ListTile(
          contentPadding: const EdgeInsets.all(8.0),
          leading: imagePath.isNotEmpty
              ? Image.asset(
                  imagePath,
                  width: 80,
                  height: 80,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(Icons.image_not_supported, size: 80);
                  },
                )
              : const Icon(Icons.image_not_supported, size: 80),
          title: Text(bird['name']),
        );
      },
    );
  }
}

// Autres pages sans le Drawer
class GalleryPage extends StatelessWidget {
  const GalleryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'Here will be the photo gallery.',
        style: TextStyle(fontSize: 24),
      ),
    );
  }
}

class EventsPage extends StatelessWidget {
  const EventsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'Upcoming events will be displayed here.',
        style: TextStyle(fontSize: 24),
      ),
    );
  }
}

class PhotographerPage extends StatelessWidget {
  const PhotographerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'Details about the photographer.',
        style: TextStyle(fontSize: 24),
      ),
    );
  }
}

class QuizPage extends StatelessWidget {
  const QuizPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'Quiz to learn bird names.',
        style: TextStyle(fontSize: 24),
      ),
    );
  }
}

class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'Contact information will be shown here.',
        style: TextStyle(fontSize: 24),
      ),
    );
  }
}

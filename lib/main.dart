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

// Breakpoints personnalisés pour différents appareils
class ScreenBreakpoints {
  static const double mobile = 600;
  static const double tablet = 800;
  static const double desktop = 1050;
}

class ResponsiveScaffold extends StatelessWidget {
  final Widget body;

  const ResponsiveScaffold({required this.body, super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Définit des seuils personnalisés pour mobile et desktop
        bool isMobile = constraints.maxWidth < ScreenBreakpoints.mobile;
        bool isTablet = constraints.maxWidth >= ScreenBreakpoints.mobile && constraints.maxWidth < ScreenBreakpoints.desktop;

        return Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: isMobile || isTablet,  // Affiche la flèche "back" uniquement en mode mobile ou tablette
            backgroundColor: const Color.fromARGB(255, 147, 151, 168),
            actions: (isMobile || isTablet) ? null : _buildNavBarActions(context),
          ),
          drawer: (isMobile || isTablet) ? _buildDrawer(context) : null, // Le menu s'affiche sur mobile et tablette
          body: body,
        );
      },
    );
  }

  static const double titleFontSize = 22;

  // Génération de la barre de navigation pour les écrans de bureau
  List<Widget> _buildNavBarActions(BuildContext context) {
    return [
      Expanded(
        child: TextButton(
          onPressed: () {
            Navigator.pushReplacementNamed(context, '/');
          },
          child: const Text('Accueil', style: TextStyle(color: Colors.white, fontSize: titleFontSize)),
        ),
      ),
      Expanded(
        child: TextButton(
          onPressed: () {
            Navigator.pushReplacementNamed(context, '/gallery');
          },
          child: const Text('Galerie photos', style: TextStyle(color: Colors.white, fontSize: titleFontSize)),
        ),
      ),
      Expanded(
        child: TextButton(
          onPressed: () {
            Navigator.pushReplacementNamed(context, '/events');
          },
          child: const Text('Événements', style: TextStyle(color: Colors.white, fontSize: titleFontSize)),
        ),
      ),
      Expanded(
        child: TextButton(
          onPressed: () {
            Navigator.pushReplacementNamed(context, '/photographer');
          },
          child: const Text('Photographe', style: TextStyle(color: Colors.white, fontSize: titleFontSize)),
        ),
      ),
      Expanded(
        child: TextButton(
          onPressed: () {
            Navigator.pushReplacementNamed(context, '/quiz');
          },
          child: const Text('Quizz', style: TextStyle(color: Colors.white, fontSize: titleFontSize)),
        ),
      ),
      Expanded(
        child: TextButton(
          onPressed: () {
            Navigator.pushReplacementNamed(context, '/contact');
          },
          child: const Text('Contact', style: TextStyle(color: Colors.white, fontSize: titleFontSize)),
        ),
      ),
    ];
  }

  Drawer _buildDrawer(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          const DrawerHeader(
            decoration: BoxDecoration(
              color: Colors.blue,
            ),
            child: Text(
              'Bird Gallery',
              style: TextStyle(
                color: Colors.white,
              ),
            ),
          ),
          ListTile(
            title: const Text('Home'),
            onTap: () {
              Navigator.pushReplacementNamed(context, '/');
            },
          ),
          ListTile(
            title: const Text('Photo Gallery'),
            onTap: () {
              Navigator.pushReplacementNamed(context, '/gallery');
            },
          ),
          ListTile(
            title: const Text('Events'),
            onTap: () {
              Navigator.pushReplacementNamed(context, '/events');
            },
          ),
          ListTile(
            title: const Text('Photographer'),
            onTap: () {
              Navigator.pushReplacementNamed(context, '/photographer');
            },
          ),
          ListTile(
            title: const Text('Quiz'),
            onTap: () {
              Navigator.pushReplacementNamed(context, '/quiz');
            },
          ),
          ListTile(
            title: const Text('Contact'),
            onTap: () {
              Navigator.pushReplacementNamed(context, '/contact');
            },
          ),
        ],
      ),
    );
  }
}

// Home Page
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveScaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Welcome to the Bird Gallery!',
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              // Affichage des données de Firestore
              Expanded(
                child: BirdsList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Widget pour récupérer et afficher les noms des oiseaux
class BirdsList extends StatefulWidget {
  const BirdsList({super.key});

  @override
  _BirdsListState createState() => _BirdsListState();
}

class _BirdsListState extends State<BirdsList> {
  // Liste pour stocker les noms des oiseaux récupérés de Firestore
  List<String> birdNames = [];

  @override
  void initState() {
    super.initState();
    getBirdsData();
  }

  Future<void> getBirdsData() async {
    // Accéder à la collection "birds" dans Firestore
    CollectionReference birdsCollection = FirebaseFirestore.instance.collection('Birds');

    // Récupérer tous les documents de la collection
    QuerySnapshot querySnapshot = await birdsCollection.get();

    // Extraire les noms d'oiseaux et les ajouter à la liste `birdNames`
    List<String> names = querySnapshot.docs.map((doc) => doc['name'] as String).toList();

    // Mettre à jour l'état pour afficher les noms d'oiseaux
    setState(() {
      birdNames = names;
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: birdNames.length,
      itemBuilder: (context, index) {
        return ListTile(
          title: Text(birdNames[index]),
        );
      },
    );
  }
}

// Other Pages (Placeholders for now)
class GalleryPage extends StatelessWidget {
  const GalleryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const ResponsiveScaffold(
      body: Center(
        child: Text(
          'Here will be the photo gallery.',
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}

class EventsPage extends StatelessWidget {
  const EventsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const ResponsiveScaffold(
      body: Center(
        child: Text(
          'Upcoming events will be displayed here.',
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}

class PhotographerPage extends StatelessWidget {
  const PhotographerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const ResponsiveScaffold(
      body: Center(
        child: Text(
          'Details about the photographer.',
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}

class QuizPage extends StatelessWidget {
  const QuizPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const ResponsiveScaffold(
      body: Center(
        child: Text(
          'Quiz to learn bird names.',
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}

class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const ResponsiveScaffold(
      body:  Center(
        child: Text(
          'Contact information will be shown here.',
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}

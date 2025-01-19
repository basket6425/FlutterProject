import 'package:flutter/material.dart';
import 'firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';

// Import des pages
import 'pages/home_page.dart';
import 'pages/gallery_page.dart' as gallery;
import 'pages/events_page.dart';
import 'pages/photographer_page.dart' as photographer;
import 'pages/quiz_page.dart';
import 'pages/contact_page.dart';
import 'pages/capture_photo_interface.dart';

/// Point d'entrée principal de l'application Flutter.
/// 
/// Initialise Firebase et lance l'application.
void main() async {
  // S'assurer que les widgets Flutter sont correctement initialisés avant d'exécuter d'autres tâches.
  WidgetsFlutterBinding.ensureInitialized();

  // Initialisation de Firebase avec les options spécifiques à la plateforme.
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Lancement de l'application Flutter.
  runApp(const MyApp());
}

/// Classe principale de l'application Flutter.
///
/// Définit le thème global et configure les routes pour la navigation.
class MyApp extends StatelessWidget {
  /// Constructeur pour la classe [MyApp].
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Titre de l'application affiché dans le gestionnaire des applications.
      title: 'Flutter Project',

      // Définition du thème global de l'application.
      theme: ThemeData(
        primarySwatch: Colors.grey,
      ),

      // Désactive le bandeau "debug" dans le coin supérieur droit.
      debugShowCheckedModeBanner: false,

      // Définition de la route initiale.
      initialRoute: '/',

      // Configuration des routes nommées pour la navigation entre les pages.
      routes: {
        '/': (context) => const HomePage(), // Page d'accueil
        '/gallery': (context) => const gallery.GalleryPage(), // Page galerie
        '/events': (context) => const EventsPage(), // Page événements
        '/photographer': (context) => const photographer.PhotographerPage(), // Page photographe
        '/quiz': (context) => const QuizPage(), // Page quiz
        '/capturePhoto': (context) => const CapturePhotoPage(), // Page capture photo
        '/contact': (context) => const ContactPage(), // Page contact
      },
    );
  }
}

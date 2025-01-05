import 'package:flutter/material.dart';
import 'firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';

// Pages
import 'pages/home_page.dart';
import 'pages/gallery_page.dart' as gallery;
import 'pages/events_page.dart';
import 'pages/photographer_page.dart' as photographer;
import 'pages/quiz_page.dart';
import 'pages/contact_page.dart';
import 'pages/capture_photo_interface.dart';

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
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const HomePage(),
        '/gallery': (context) => const gallery.GalleryPage(),
        '/events': (context) => const EventsPage(),
        '/photographer': (context) => const photographer.PhotographerPage(),
        '/quiz': (context) => const QuizPage(),
        '/capturePhoto': (context) => const CapturePhotoPage(),
        '/contact': (context) => const ContactPage(),
      },
    );
  }
}

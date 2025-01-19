/// Interface pour la gestion de la capture de photo.
///
/// Ce fichier utilise le mécanisme d'importation conditionnelle de Dart
/// pour inclure la version appropriée en fonction de la plateforme cible.
/// 
/// - Sur les plateformes Web, `capture_photo_web.dart` est importé.
/// - Sur les plateformes mobiles (Android/iOS), `capture_photo_mobile.dart` est importé.
library;
export 'capture_photo_mobile.dart'
    if (dart.library.html) 'capture_photo_web.dart';

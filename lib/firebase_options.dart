import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        return macos;
      case TargetPlatform.windows:
        return windows;
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for linux - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyDxzbdtwM1wqXGC46jO-g8-Cbw4fFGeboU',
    appId: '1:202112795597:web:29e22e6e0635ecf50bfa84',
    messagingSenderId: '202112795597',
    projectId: 'flutterproject-413b7',
    authDomain: 'flutterproject-413b7.firebaseapp.com',
    storageBucket: 'flutterproject-413b7.appspot.com',
    measurementId: 'G-CZ8GVRNWPR',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyB9Rzj6AM0UkCwafOivwDnh2S2UCJsnO0E',
    appId: '1:202112795597:android:1c29a8fef25b0a760bfa84',
    messagingSenderId: '202112795597',
    projectId: 'flutterproject-413b7',
    storageBucket: 'flutterproject-413b7.appspot.com',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyB_KWfsM8GrDIME_f07rOeaCUEVdHsRC_k',
    appId: '1:202112795597:ios:a4bf284ef9b8e34c0bfa84',
    messagingSenderId: '202112795597',
    projectId: 'flutterproject-413b7',
    storageBucket: 'flutterproject-413b7.appspot.com',
    iosBundleId: 'com.example.flutterProject',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyB_KWfsM8GrDIME_f07rOeaCUEVdHsRC_k',
    appId: '1:202112795597:ios:a4bf284ef9b8e34c0bfa84',
    messagingSenderId: '202112795597',
    projectId: 'flutterproject-413b7',
    storageBucket: 'flutterproject-413b7.appspot.com',
    iosBundleId: 'com.example.flutterProject',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyDxzbdtwM1wqXGC46jO-g8-Cbw4fFGeboU',
    appId: '1:202112795597:web:83360e52d76c61990bfa84',
    messagingSenderId: '202112795597',
    projectId: 'flutterproject-413b7',
    authDomain: 'flutterproject-413b7.firebaseapp.com',
    storageBucket: 'flutterproject-413b7.appspot.com',
    measurementId: 'G-8GC1Q6QDP1',
  );
}

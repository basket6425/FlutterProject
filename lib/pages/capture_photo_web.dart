// capture_photo_web.dart
import 'package:flutter/material.dart';
// ignore: avoid_web_libraries_in_flutter
import 'dart:html' as html;
import 'dart:ui_web' as ui if (dart.library.html) 'dart:ui_web';

import '../widgets/responsive_scaffold.dart';

/// Page de capture de photo pour Flutter Web.
///
/// Cette page permet d'activer la caméra, de capturer des photos
/// et de les afficher sous forme de liste horizontale.
class CapturePhotoPage extends StatefulWidget {
  /// Constructeur de la page de capture photo.
  const CapturePhotoPage({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _CapturePhotoPageState createState() => _CapturePhotoPageState();
}

/// État associé à la page [CapturePhotoPage].
///
/// Gère l'activation de la caméra, la capture de photos, et
/// l'affichage des photos capturées.
class _CapturePhotoPageState extends State<CapturePhotoPage> {
  /// Identifiant unique pour l'aperçu vidéo.
  String? _videoElementId;

  /// Élément vidéo pour afficher l'aperçu de la caméra.
  html.VideoElement? _videoElement;

  /// Flux de la caméra.
  html.MediaStream? _localStream;

  /// Liste des photos capturées sous forme d'URLs de données.
  final List<String> _capturedImages = [];

  /// Contrôleur pour la liste des photos (défilement horizontal).
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    // La caméra n'est pas activée par défaut, l'utilisateur doit cliquer sur le bouton pour l'activer.
  }

  /// Active la caméra et affiche l'aperçu vidéo.
  ///
  /// Enregistre un nouvel identifiant pour l'élément vidéo et configure
  /// les contraintes pour accéder à la caméra frontale.
  Future<void> _enableCameraWeb() async {
    try {
      final newId = 'videoElement_${DateTime.now().millisecondsSinceEpoch}';

      final video = html.VideoElement()
        ..autoplay = true
        ..style.objectFit = 'cover';

      // Enregistrement de l'élément vidéo dans le registre de vues.
      ui.platformViewRegistry.registerViewFactory(
        newId,
        (int viewId) => video,
      );

      // Configuration des contraintes pour accéder à la caméra.
      final constraints = {
        'video': {'facingMode': 'user'}
      };
      final stream =
          await html.window.navigator.mediaDevices!.getUserMedia(constraints);

      video.srcObject = stream;

      setState(() {
        _videoElementId = newId;
        _videoElement = video;
        _localStream = stream;
      });
    } catch (e) {
      debugPrint("Erreur lors de l'accès à la caméra Web : $e");
    }
  }

  /// Désactive la caméra et libère les ressources associées.
  Future<void> _disableCameraWeb() async {
    if (_localStream != null) {
      _localStream!.getTracks().forEach((track) => track.stop());
      _localStream = null;
    }
    if (_videoElement != null) {
      _videoElement!.srcObject = null;
    }
    setState(() {
      _videoElementId = null;
      _videoElement = null;
    });
  }

  /// Capture une photo à partir de l'aperçu vidéo.
  ///
  /// Utilise un élément `<canvas>` HTML pour capturer l'image
  /// en tant qu'URL de données.
  Future<void> _capturePhotoWeb() async {
    if (_videoElement == null) return;
    final canvas = html.CanvasElement()
      ..width = _videoElement!.videoWidth
      ..height = _videoElement!.videoHeight;
    final ctx = canvas.context2D;
    ctx.drawImage(_videoElement!, 0, 0);

    setState(() {
      _capturedImages.add(canvas.toDataUrl());
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final imageSize = screenHeight * 0.2;

    return ResponsiveScaffold(
      body: Container(
        padding: const EdgeInsets.only(top: 20),
        color: const Color.fromARGB(221, 32, 32, 32),
        child: Column(
          children: [
            // Aperçu vidéo.
            Expanded(
              flex: 2,
              child: Center(
                child: AspectRatio(
                  aspectRatio: 1,
                  child: (_localStream != null && _videoElementId != null)
                      ? HtmlElementView(viewType: _videoElementId!)
                      : const Center(
                          child: Text(
                            "Caméra désactivée (web)",
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                ),
              ),
            ),
            const SizedBox(height: 10),

            // Boutons pour activer/désactiver la caméra et capturer des photos.
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () async {
                    if (_localStream == null) {
                      await _enableCameraWeb();
                    } else {
                      await _disableCameraWeb();
                    }
                  },
                  child: Text(
                    (_localStream == null)
                        ? "Activer la caméra"
                        : "Désactiver la caméra",
                  ),
                ),
                const SizedBox(width: 20),
                if (_localStream != null)
                  ElevatedButton(
                    onPressed: _capturePhotoWeb,
                    child: const Text("Capturer une photo"),
                  ),
              ],
            ),
            const SizedBox(height: 10),

            // Liste des photos capturées.
            if (_capturedImages.isNotEmpty)
              SizedBox(
                height: imageSize,
                child: GestureDetector(
                  onHorizontalDragUpdate: (details) {
                    _scrollController.jumpTo(
                      _scrollController.offset - details.delta.dx,
                    );
                  },
                  child: ListView.builder(
                    controller: _scrollController,
                    scrollDirection: Axis.horizontal,
                    itemCount: _capturedImages.length,
                    itemBuilder: (context, index) {
                      final imagePath = _capturedImages[index];
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 5),
                        child: Container(
                          width: imageSize,
                          height: imageSize,
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey),
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(5),
                            child: Image.network(
                              imagePath,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _disableCameraWeb();
    super.dispose();
  }
}

// capture_photo_web.dart
import 'package:flutter/material.dart';
// ignore: avoid_web_libraries_in_flutter
import 'dart:html' as html;
import 'dart:ui_web' as ui if (dart.library.html) 'dart:ui_web';

import '../widgets/responsive_scaffold.dart';

class CapturePhotoPage extends StatefulWidget {
  const CapturePhotoPage({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _CapturePhotoPageState createState() => _CapturePhotoPageState();
}

class _CapturePhotoPageState extends State<CapturePhotoPage> {
  // Variables pour Flutter Web
  String? _videoElementId;
  html.VideoElement? _videoElement;
  html.MediaStream? _localStream;

  // Galerie
  final List<String> _capturedImages = [];
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    // Par défaut, rien n'est fait, on attend l'activation
  }

  Future<void> _enableCameraWeb() async {
    try {
      final newId = 'videoElement_${DateTime.now().millisecondsSinceEpoch}';

      final video = html.VideoElement()
        ..autoplay = true
        ..style.objectFit = 'cover';

      ui.platformViewRegistry.registerViewFactory(
        newId,
        (int viewId) => video,
      );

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
            // Aperçu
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

            // Boutons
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
                    (_localStream == null) ? "Activer la caméra" : "Désactiver la caméra",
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

            // Liste de photos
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

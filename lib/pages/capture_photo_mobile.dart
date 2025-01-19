// capture_photo_mobile.dart
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:permission_handler/permission_handler.dart';

import '../widgets/responsive_scaffold.dart';

/// Page de capture de photo pour Android/iOS.
///
/// Cette page permet d'activer la caméra, de capturer des photos,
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
/// Gère l'activation de la caméra, la capture de photos et
/// l'affichage des photos capturées.
class _CapturePhotoPageState extends State<CapturePhotoPage> {
  // ----------------------------------------------------------------
  // Variables pour gérer la caméra
  // ----------------------------------------------------------------

  /// Contrôleur de la caméra.
  CameraController? _cameraController;

  /// Liste des caméras disponibles sur le dispositif.
  List<CameraDescription> _cameras = [];

  /// Indique si la caméra est initialisée.
  bool _isInitialized = false;

  // ----------------------------------------------------------------
  // Galerie des photos capturées
  // ----------------------------------------------------------------

  /// Liste des chemins des photos capturées.
  final List<String> _capturedImages = [];

  /// Contrôleur de défilement pour la liste des photos.
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _initializeCameraListMobile();
  }

  /// Initialise la liste des caméras disponibles sur le dispositif.
  Future<void> _initializeCameraListMobile() async {
    try {
      _cameras = await availableCameras();
    } catch (e) {
      debugPrint("Erreur lors de la récupération des caméras : $e");
    }
  }

  /// Vérifie ou demande la permission d'accéder à la caméra.
  ///
  /// Retourne `true` si la permission est accordée, `false` sinon.
  Future<bool> _checkCameraPermission() async {
    final status = await Permission.camera.status;
    if (!status.isGranted) {
      final result = await Permission.camera.request();
      return result.isGranted;
    }
    return true;
  }

  /// Initialise la caméra pour l'aperçu.
  Future<void> _initializeCameraMobile() async {
    try {
      if (_cameras.isEmpty) {
        _cameras = await availableCameras();
      }
      _cameraController = CameraController(
        _cameras.first, // Utilise la première caméra disponible.
        ResolutionPreset.medium, // Définir la résolution de la caméra.
      );
      await _cameraController!.initialize();
      setState(() {
        _isInitialized = true;
      });
    } catch (e) {
      debugPrint("Erreur lors de l'accès à la caméra mobile : $e");
    }
  }

  /// Désactive la caméra et libère les ressources associées.
  Future<void> _disposeCameraMobile() async {
    await _cameraController?.dispose();
    _cameraController = null;
    setState(() {
      _isInitialized = false;
    });
  }

  /// Capture une photo à partir de l'aperçu de la caméra.
  ///
  /// Ajoute le chemin de la photo capturée à la liste `_capturedImages`.
  Future<void> _capturePhotoMobile() async {
    try {
      final image = await _cameraController!.takePicture();
      setState(() {
        _capturedImages.add(image.path);
      });
    } catch (e) {
      debugPrint("Erreur lors de la capture de la photo : $e");
    }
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
            // ----------------------------------------------------------------
            // Aperçu de la caméra
            // ----------------------------------------------------------------
            Expanded(
              flex: 2,
              child: Center(
                child: AspectRatio(
                  aspectRatio: 1,
                  child: _isInitialized && _cameraController != null
                      ? CameraPreview(_cameraController!)
                      : const Center(
                          child: Text(
                            "Caméra désactivée (Mobile)",
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                ),
              ),
            ),
            const SizedBox(height: 10),

            // ----------------------------------------------------------------
            // Boutons pour activer/désactiver la caméra et capturer une photo
            // ----------------------------------------------------------------
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () async {
                    if (_isInitialized) {
                      // Désactiver la caméra.
                      await _disposeCameraMobile();
                    } else {
                      // Activer la caméra.
                      final isGranted = await _checkCameraPermission();
                      if (isGranted) {
                        await _initializeCameraMobile();
                      } else {
                        debugPrint("Permission caméra refusée.");
                      }
                    }
                  },
                  child: Text(
                    _isInitialized ? "Désactiver la caméra" : "Activer la caméra",
                  ),
                ),
                const SizedBox(width: 5),
                if (_isInitialized)
                  ElevatedButton(
                    onPressed: _capturePhotoMobile,
                    child: const Text("Capturer une photo"),
                  ),
              ],
            ),
            const SizedBox(height: 5),

            // ----------------------------------------------------------------
            // Liste des photos capturées
            // ----------------------------------------------------------------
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
                            child: Image.file(
                              File(imagePath),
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
    _disposeCameraMobile();
    super.dispose();
  }
}

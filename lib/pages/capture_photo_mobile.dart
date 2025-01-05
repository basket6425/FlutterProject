// capture_photo_mobile.dart
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:permission_handler/permission_handler.dart';

import '../widgets/responsive_scaffold.dart';

class CapturePhotoPage extends StatefulWidget {
  const CapturePhotoPage({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _CapturePhotoPageState createState() => _CapturePhotoPageState();
}

class _CapturePhotoPageState extends State<CapturePhotoPage> {
  // ------------------------------------------------------------
  //    Variables pour ANDROID / iOS
  // ------------------------------------------------------------
  CameraController? _cameraController;
  List<CameraDescription> _cameras = [];
  bool _isInitialized = false;

  // Galerie de photos
  final List<String> _capturedImages = [];
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _initializeCameraListMobile();
  }

  // Récupération liste caméras
  Future<void> _initializeCameraListMobile() async {
    try {
      _cameras = await availableCameras();
    } catch (e) {
      debugPrint("Erreur lors de la récupération des caméras : $e");
    }
  }

  // Vérifie/ Demande la permission
  Future<bool> _checkCameraPermission() async {
    final status = await Permission.camera.status;
    if (!status.isGranted) {
      final result = await Permission.camera.request();
      return result.isGranted;
    }
    return true;
  }

  // Initialise la caméra
  Future<void> _initializeCameraMobile() async {
    try {
      if (_cameras.isEmpty) {
        _cameras = await availableCameras();
      }
      _cameraController = CameraController(
        _cameras.first,
        ResolutionPreset.medium,
      );
      await _cameraController!.initialize();
      setState(() {
        _isInitialized = true;
      });
    } catch (e) {
      debugPrint("Erreur lors de l'accès à la caméra mobile : $e");
    }
  }

  // Désactive la caméra
  Future<void> _disposeCameraMobile() async {
    await _cameraController?.dispose();
    _cameraController = null;
    setState(() {
      _isInitialized = false;
    });
  }

  // Capture photo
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
            // Aperçu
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

            // Deux boutons
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () async {
                    if (_isInitialized) {
                      // Désactiver
                      await _disposeCameraMobile();
                    } else {
                      // Activer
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

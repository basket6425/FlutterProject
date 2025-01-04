import 'package:flutter/material.dart';
import 'package:camera/camera.dart'; // Package Camera pour Android/iOS
import 'dart:io'; // Pour manipuler des fichiers locaux (Android/iOS)
import '../widgets/responsive_scaffold.dart'; // Navbar intégrée

// Import conditionnel pour Flutter Web
import 'dart:html' as html;
import 'package:flutter/foundation.dart' show kIsWeb;

// Import conditionnel de `dart:ui` uniquement pour Flutter Web
import 'dart:ui_web' as ui if (dart.library.html) 'dart:ui_web';

// Plugin pour gérer les permissions (mobile)
import 'package:permission_handler/permission_handler.dart';

class CapturePhotoPage extends StatefulWidget {
  const CapturePhotoPage({super.key});

  @override
  _CapturePhotoPageState createState() => _CapturePhotoPageState();
}

class _CapturePhotoPageState extends State<CapturePhotoPage> {
  // ------------------------------------------------------------
  //    Variables pour ANDROID / iOS
  // ------------------------------------------------------------
  CameraController? _cameraController;
  List<CameraDescription> _cameras = [];
  bool _isInitialized = false;

  // ------------------------------------------------------------
  //    Variables pour WEB
  // ------------------------------------------------------------
  /// La variable `_videoElementId` va changer à chaque activation
  /// pour forcer la reconstruction correcte côté Flutter.
  String? _videoElementId;
  html.VideoElement? _videoElement;
  html.MediaStream? _localStream;

  // ------------------------------------------------------------
  //    Galerie de photos
  // ------------------------------------------------------------
  List<String> _capturedImages = [];
  ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    if (kIsWeb) {
      // Sur le Web, on n'initialise pas
      // le VideoElement ici. On attend que l'user l'active.
    } else {
      // Sur mobile, on se contente de récupérer la liste des caméras.
      _initializeCameraListMobile();
    }
  }

  // ------------------------------------------------------------
  //    WEB : Création dynamique du <video> et activation
  // ------------------------------------------------------------
  Future<void> _enableCameraWeb() async {
    try {
      // 1) Génère un nouvel ID unique
      final newId = 'videoElement_${DateTime.now().millisecondsSinceEpoch}';

      // 2) Crée un nouveau VideoElement
      final video = html.VideoElement()
        ..autoplay = true
        ..style.objectFit = 'cover';

      // 3) Enregistre une nouvelle viewFactory avec cet ID
      ui.platformViewRegistry.registerViewFactory(
        newId,
        (int viewId) => video,
      );

      // 4) Demande l'accès à la caméra
      final constraints = {
        'video': {'facingMode': 'user'}
      };
      final stream =
          await html.window.navigator.mediaDevices!.getUserMedia(constraints);

      // 5) Associe le flux à notre nouvel élément video
      video.srcObject = stream;

      // 6) Mets à jour l'état pour que la vue utilise le nouvel ID
      setState(() {
        _videoElementId = newId;
        _videoElement = video;
        _localStream = stream;
      });
    } catch (e) {
      print("Erreur lors de l'accès à la caméra Web : $e");
    }
  }

  Future<void> _disableCameraWeb() async {
    if (_localStream != null) {
      _localStream!.getTracks().forEach((track) => track.stop());
      _localStream = null;
    }
    // Enlevant le srcObject, on "désactive" l'aperçu dans l'élément video
    if (_videoElement != null) {
      _videoElement!.srcObject = null;
    }

    setState(() {
      _videoElementId = null;
      _videoElement = null;
    });
  }

  Future<void> _capturePhotoWeb() async {
    // On vérifie que l'élément video est bien là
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

  // ------------------------------------------------------------
  //    MOBILE : Récupération liste caméras et permission
  // ------------------------------------------------------------
  Future<void> _initializeCameraListMobile() async {
    try {
      _cameras = await availableCameras();
    } catch (e) {
      print("Erreur lors de la récupération des caméras : $e");
    }
  }

  Future<bool> _checkCameraPermission() async {
    final status = await Permission.camera.status;
    if (!status.isGranted) {
      final result = await Permission.camera.request();
      return result.isGranted;
    }
    return true;
  }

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
      print("Erreur lors de l'accès à la caméra mobile : $e");
    }
  }

  Future<void> _disposeCameraMobile() async {
    await _cameraController?.dispose();
    _cameraController = null;
    setState(() {
      _isInitialized = false;
    });
  }

  Future<void> _capturePhotoMobile() async {
    try {
      final image = await _cameraController!.takePicture();
      setState(() {
        _capturedImages.add(image.path);
      });
    } catch (e) {
      print("Erreur lors de la capture de la photo : $e");
    }
  }

  // ------------------------------------------------------------
  //    BUILD
  // ------------------------------------------------------------
  @override
  Widget build(BuildContext context) {
    final double screenHeight = MediaQuery.of(context).size.height;
    return ResponsiveScaffold(
      body: Container(
        color: const Color.fromARGB(221, 32, 32, 32), // Fond sombre
        child: Column(
          children: [
            // --------------------------------------------------------
            //  Aperçu de la caméra
            // --------------------------------------------------------
            const SizedBox(height: 20),
            Expanded(
              flex: 2, 
              child: Center(
                child: AspectRatio(
                  aspectRatio: 1,
                  child: kIsWeb
                      ? (_localStream != null && _videoElementId != null
                          ? HtmlElementView(viewType: _videoElementId!)
                          : const Text(
                              "Caméra désactivée (Web)",
                              style: TextStyle(color: Colors.white),
                            ))
                      : (_isInitialized && _cameraController != null
                          ? CameraPreview(_cameraController!)
                          : const Text(
                              "Caméra désactivée (Mobile)",
                              style: TextStyle(color: Colors.white),
                            )),
                ),
              ),
            ),
            const SizedBox(height: 10),

            // --------------------------------------------------------
            //  Les deux boutons en-dessous de l'aperçu (dans un Row)
            // --------------------------------------------------------
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () async {
                    if (kIsWeb) {
                      // WEB
                      if (_localStream == null) {
                        // Activer
                        await _enableCameraWeb();
                      } else {
                        // Désactiver
                        await _disableCameraWeb();
                      }
                    } else {
                      // MOBILE
                      if (_isInitialized) {
                        // Caméra déjà active => désactiver
                        await _disposeCameraMobile();
                      } else {
                        // Caméra désactivée => on demande la permission et on active
                        final isGranted = await _checkCameraPermission();
                        if (isGranted) {
                          await _initializeCameraMobile();
                        } else {
                          print("Permission caméra refusée.");
                        }
                      }
                    }
                  },
                  child: Text(
                    (kIsWeb ? (_localStream == null) : (!_isInitialized))
                        ? "Activer la caméra"
                        : "Désactiver la caméra",
                  ),
                ),
                const SizedBox(width: 20),
                if ((kIsWeb && _localStream != null) || (_isInitialized))
                  ElevatedButton(
                    onPressed: () {
                      if (kIsWeb) {
                        _capturePhotoWeb();
                      } else {
                        _capturePhotoMobile();
                      }
                    },
                    child: const Text("Capturer une photo"),
                  ),
              ],
            ),
            const SizedBox(height: 10),

            // --------------------------------------------------------
            //  Liste de photos
            // --------------------------------------------------------
            if (_capturedImages.isNotEmpty)
              SizedBox(
                height: screenHeight * 0.2,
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
                          width: screenHeight * 0.2,
                          height: screenHeight * 0.2,
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey),
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(5),
                            child: kIsWeb
                                ? Image.network(
                                    imagePath,
                                    fit: BoxFit.cover,
                                  )
                                : Image.file(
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

  // ------------------------------------------------------------
  //    DISPOSE
  // ------------------------------------------------------------
  @override
  void dispose() {
    if (kIsWeb) {
      _disableCameraWeb();
    } else {
      _disposeCameraMobile();
    }
    super.dispose();
  }
}

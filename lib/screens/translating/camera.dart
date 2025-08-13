import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:flutter/services.dart'; // For SystemChrome
import 'SelectLanguage.dart'; // Import the new screen

// Global variable to store a list of available cameras
List<CameraDescription> cameras = [];

// Initialize cameras before running the app
Future<void> initializeCameras() async {
  try {
    WidgetsFlutterBinding.ensureInitialized();
    cameras = await availableCameras();
  } on CameraException catch (e) {
    print('Error initializing cameras: $e');
  }
}

class CameraUI extends StatefulWidget {
  const CameraUI({super.key});

  @override
  State<CameraUI> createState() => _CameraUIState();
}

class _CameraUIState extends State<CameraUI> {
  CameraController? _cameraController;
  Future<void>? _initializeControllerFuture;
  bool _isCameraInitialized = false;
  String _selectedLanguage1 = 'Korean'; // This will be the "Translate from" language
  String _selectedLanguage2 = 'English'; // This will be the "Translate to" language


  @override
  void initState() {
    super.initState();
    // Hide system UI for true full screen
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersive);
    _initializeCamera();
  }

  @override
  void dispose() {
    // Restore system UI when leaving
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    _cameraController?.dispose();
    super.dispose();
  }

  Future<void> _initializeCamera() async {
    if (cameras.isEmpty) {
      await initializeCameras();
      if (cameras.isEmpty) {
        print('No cameras found on this device.');
        return;
      }
    }

    final firstCamera = cameras.first;

    _cameraController = CameraController(
      firstCamera,
      ResolutionPreset.max,
      enableAudio: false,
    );

    _initializeControllerFuture = _cameraController!.initialize().then((_) {
      if (!mounted) {
        return;
      }
      setState(() {
        _isCameraInitialized = true;
      });
    }).catchError((e) {
      if (e is CameraException) {
        switch (e.code) {
          case 'CameraAccessDenied':
            print('User denied camera access.');
            break;
          default:
            print('Error initializing camera: ${e.description}');
            break;
        }
      }
    });
  }

  // Function to navigate to language selection and update selected language
  void _navigateToLanguageSelection(bool isFromLanguage) async {
    final String? selectedLanguage = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SelectLanguage(
          title: isFromLanguage ? 'Translate from' : 'Translate to',
          initialSelectedLanguage: isFromLanguage ? _selectedLanguage1 : _selectedLanguage2,
          onLanguageSelected: (language) {
            if (isFromLanguage) {
              setState(() {
                _selectedLanguage1 = language;
              });
            } else {
              setState(() {
                _selectedLanguage2 = language;
              });
            }
          },
        ),
      ),
    );

    if (selectedLanguage != null) {
      if (isFromLanguage) {
        setState(() {
          _selectedLanguage1 = selectedLanguage;
        });
      } else {
        setState(() {
          _selectedLanguage2 = selectedLanguage;
        });
      }
    }
  }

  // Helper widget for language dropdowns
  Widget _buildLanguageDropdown(String selectedLanguage, bool isFromLanguage) {
    return GestureDetector(
      onTap: () => _navigateToLanguageSelection(isFromLanguage),
      child: Row(
        children: [
          Text(
            selectedLanguage,
            style: TextStyle(color: Colors.black, fontSize: 18),
          ),
          Icon(Icons.keyboard_arrow_down, color: Colors.black),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Get screen dimensions
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final statusBarHeight = MediaQuery.of(context).padding.top;
    final bottomPadding = MediaQuery.of(context).padding.bottom;

    // Responsive sizing calculations
    final isTablet = screenWidth > 600;
    final buttonSizeMultiplier = isTablet ? 1.3 : 1.0;
    final fontSizeMultiplier = isTablet ? 1.2 : 1.0;

    return Scaffold(
      // Remove any background color to ensure full screen
      body: Stack(
        children: [
          // Full screen camera preview
          Positioned.fill(
            child: FutureBuilder<void>(
              future: _initializeControllerFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.done) {
                  if (_cameraController != null && _cameraController!.value.isInitialized) {
                    // Full screen camera preview
                    return FittedBox(
                      fit: BoxFit.cover,
                      child: SizedBox(
                        width: _cameraController!.value.previewSize!.height,
                        height: _cameraController!.value.previewSize!.width,
                        child: CameraPreview(_cameraController!),
                      ),
                    );
                  } else {
                    return Container(
                      color: Colors.black,
                      child: Center(
                        child: Text(
                          'Failed to initialize camera. Check permissions.',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16 * fontSizeMultiplier,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    );
                  }
                } else {
                  return Container(
                    color: Colors.black,
                    child: const Center(
                      child: CircularProgressIndicator(color: Colors.white),
                    ),
                  );
                }
              },
            ),
          ),

          // Overlay UI elements
          // Top bar with back button and title
          Positioned(
            top: statusBarHeight + (screenHeight * 0.01),
            left: 0,
            right: 0,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.04),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: 48 * buttonSizeMultiplier,
                    height: 48 * buttonSizeMultiplier,
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.3),
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      icon: Icon(
                        Icons.arrow_back_ios,
                        color: Colors.white,
                        size: 20 * buttonSizeMultiplier,
                      ),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: screenWidth * 0.04,
                      vertical: screenHeight * 0.01,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      'Translate Images',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18 * fontSizeMultiplier,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  Container(
                    width: 48 * buttonSizeMultiplier,
                    height: 48 * buttonSizeMultiplier,
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.3),
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      icon: Icon(
                        Icons.more_vert,
                        color: Colors.white,
                        size: 20 * buttonSizeMultiplier,
                      ),
                      onPressed: () {
                        // Handle more options
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Bottom controls
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Camera controls
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: screenWidth * 0.1,
                    vertical: screenHeight * 0.025,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      // Star/Magic wand icon button
                      Container(
                        width: 60 * buttonSizeMultiplier,
                        height: 60 * buttonSizeMultiplier,
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.4),
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white.withOpacity(0.3), width: 1),
                        ),
                        child: IconButton(
                          icon: Icon(
                            Icons.auto_awesome_outlined,
                            color: Colors.white,
                            size: 30 * buttonSizeMultiplier,
                          ),
                          onPressed: () {
                            // Handle star/magic wand action
                          },
                        ),
                      ),
                      // Blue capture button
                      Container(
                        width: 80 * buttonSizeMultiplier,
                        height: 80 * buttonSizeMultiplier,
                        decoration: BoxDecoration(
                          color: Colors.blue,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.blue.withOpacity(0.3),
                              blurRadius: 10,
                              spreadRadius: 2,
                            ),
                          ],
                        ),
                        child: IconButton(
                          icon: Icon(
                            Icons.camera_alt,
                            color: Colors.white,
                            size: 40 * buttonSizeMultiplier,
                          ),
                          onPressed: () async {
                            try {
                              await _initializeControllerFuture;
                              if (_cameraController != null && _cameraController!.value.isInitialized) {
                                final image = await _cameraController!.takePicture();
                                print('Picture taken: ${image.path}');
                                // Process image
                              } else {
                                print('Camera not initialized. Cannot take picture.');
                              }
                            } catch (e) {
                              print('Error taking picture: $e');
                            }
                          },
                        ),
                      ),
                      // Gallery icon button
                      Container(
                        width: 60 * buttonSizeMultiplier,
                        height: 60 * buttonSizeMultiplier,
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.4),
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white.withOpacity(0.3), width: 1),
                        ),
                        child: IconButton(
                          icon: Icon(
                            Icons.image_outlined,
                            color: Colors.white,
                            size: 30 * buttonSizeMultiplier,
                          ),
                          onPressed: () {
                            // Handle gallery access
                          },
                        ),
                      ),
                    ],
                  ),
                ),

                // Language selection - Full width white container
                Container(
                  color: Colors.white, // White background for language selection
                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical:40.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildLanguageDropdown(_selectedLanguage1, true), // "Translate from" language
                      Icon(Icons.compare_arrows, color: Colors.grey[600]), // Swap icon
                      _buildLanguageDropdown(_selectedLanguage2, false), // "Translate to" language
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
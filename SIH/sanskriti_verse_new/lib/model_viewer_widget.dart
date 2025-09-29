import 'package:flutter/material.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';

class ModelViewerWidget extends StatelessWidget {
  final String modelPath;
  final String mode; // "ar" or "vr"

  const ModelViewerWidget({
    super.key,
    required this.modelPath,
    required this.mode,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Model in ${mode.toUpperCase()}")),
      body: Center(
        child: ModelViewer(
          src: modelPath,
          alt: "3D model",
          autoRotate: true,
          cameraControls: true,
          ar: mode == "ar",
          arModes: ["scene-viewer", "webxr", "quick-look"], // ✅
          disableZoom: false,
          backgroundColor:
          mode == "vr" ? Colors.black : Colors.white, // VR = black
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';

class VRViewPage extends StatelessWidget {
  final String modelPath;
  const VRViewPage({super.key, required this.modelPath});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // entire screen background
      appBar: AppBar(
        title: const Text("VR View"),
        backgroundColor: Colors.black, // app bar also black
      ),
      body: Center(
        child: Container(
          color: Colors.black, // container background
          child: ModelViewer(
            src: modelPath,          // asset path or network URL
            alt: "3D Model",
            autoRotate: true,
            cameraControls: true,   // allow rotate/zoom
            backgroundColor: Colors.black, // model viewer background
            ar: true,               // optional AR support
            iosSrc: modelPath,      // for iOS support
            disableZoom: false,
            enablePan: true,
          ),
        ),
      ),
    );
  }
}
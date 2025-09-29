import 'package:flutter/material.dart';
import 'package:ar_flutter_plugin/ar_flutter_plugin.dart';
import 'package:ar_flutter_plugin/models/ar_node.dart';
import 'package:vector_math/vector_math_64.dart';


class ARViewPage extends StatefulWidget {
  final String modelPath;
  const ARViewPage({super.key, required this.modelPath});

  @override
  State<ARViewPage> createState() => _ARViewPageState();
}

class _ARViewPageState extends State<ARViewPage> {
  late ARSessionManager arSessionManager;
  late ARObjectManager arObjectManager;
  ARNode? modelNode;

  @override
  void dispose() {
    arSessionManager.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("AR View")),
      body: ARView(
        onARViewCreated: onARViewCreated,
      ),
    );
  }

  void onARViewCreated(
      ARSessionManager sessionManager,
      ARObjectManager objectManager,
      ARAnchorManager anchorManager) {
    arSessionManager = sessionManager;
    arObjectManager = objectManager;

    arSessionManager.onInitialize(
      showFeaturePoints: false,
      showPlanes: true,
      handleTaps: true,
    );

    arObjectManager.onInitialize();

    add3DModel();
  }

  Future<void> add3DModel() async {
    var node = ARNode(
      type: NodeType.webGLB, // supports .glb/.gltf
      uri: widget.modelPath,
      scale: vector.Vector3(0.2, 0.2, 0.2),
      position: vector.Vector3(0.0, 0.0, -0.5),
      rotation: vector.Vector4(1.0, 0.0, 0.0, 0.0),
    );

    bool? didAddNode = await arObjectManager.addNode(node);
    if (didAddNode!) modelNode = node;

    // Optional: enable gestures
    arObjectManager.onNodePan = (nodes, translation) {
      nodes.first.position.add(translation);
    };
    arObjectManager.onNodeRotation = (nodes, rotation) {
      nodes.first.eulerAngles = rotation;
    };
    arObjectManager.onNodeScale = (nodes, scale) {
      nodes.first.scale = scale;
    };
  }
}

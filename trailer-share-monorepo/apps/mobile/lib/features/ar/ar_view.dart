import 'package:flutter/material.dart';
import 'package:ar_flutter_plugin/ar_flutter_plugin.dart';

/// A minimal AR view to place a 1:1 scaled trailer model next to the car.
class ARViewScreen extends StatefulWidget {
  const ARViewScreen({super.key});

  @override
  State<ARViewScreen> createState() => _ARViewScreenState();
}

class _ARViewScreenState extends State<ARViewScreen> {
  ARSessionManager? _sessionManager;
  ARObjectManager? _objectManager;
  ARNode? _trailerNode;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AR-просмотр прицепа')),
      body: ARView(
        onARViewCreated: _onARViewCreated,
        planeDetectionConfig: PlaneDetectionConfig.horizontal,
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _placeModel,
        label: const Text('Поставить 1:1'),
        icon: const Icon(Icons.view_in_ar),
      ),
    );
  }

  Future<void> _onARViewCreated(ARSessionManager sessionManager, ARObjectManager objectManager, {ARAnchorManager? arAnchorManager, ARLocationManager? arLocationManager}) async {
    _sessionManager = sessionManager;
    _objectManager = objectManager;
    await _sessionManager!.setupCamera();
    await _objectManager!.setup();
  }

  Future<void> _placeModel() async {
    if (_objectManager == null) return;
    // Real world scale: 1 meter == 1 unit in AR. Our model must be exported at meters.
    final node = ARNode(
      type: NodeType.localGLTF2,
      uri: 'assets/3d/trailer.glb',
      scale: Vector3(1.0, 1.0, 1.0),
      position: Vector3(0.0, 0.0, -2.0), // 2 meters in front
    );
    final didAdd = await _objectManager!.addNode(node);
    if (didAdd!) {
      setState(() => _trailerNode = node);
    }
  }
}

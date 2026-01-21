import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:mirror/components/dotted_line.dart';
import 'package:mirror/components/straight_line.dart';

late List<CameraDescription> cameras;

Future<void> setCamaras() async {
  cameras = await availableCameras();
}

class CameraScreen extends StatefulWidget {
  const CameraScreen({super.key});

  @override
  State<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen> {
  late CameraController _controller;
  bool _initialized = false;
  bool _isMirrored = false;
  bool _showLines = true;
  double _lineOffset = 0.0;

  @override
  void initState() {
    super.initState();

    final frontCamera = cameras.firstWhere(
      (camera) => camera.lensDirection == CameraLensDirection.front,
    );

    _controller = CameraController(
      frontCamera,
      ResolutionPreset.max,
      enableAudio: false,
    );

    _controller.initialize().then((_) {
      if (!mounted) return;
      setState(() => _initialized = true);
    });
  }

  @override
  Widget build(BuildContext context) {
    if (!_initialized) {
      return const Scaffold(
        backgroundColor: Colors.black,
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      backgroundColor: Colors.black,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            _isMirrored = !_isMirrored;
          });
        },
        child: const Icon(Icons.flip),
      ),
      body: Stack(
        children: [
          SizedBox.expand(
            child: FittedBox(
              fit: BoxFit.cover,
              child: SizedBox(
                width: _controller.value.previewSize!.height,
                height: _controller.value.previewSize!.width,
                child: Transform.scale(
                  scaleX: _isMirrored ? -1 : 1,
                  child: CameraPreview(_controller),
                ),
              ),
            ),
          ),

          if (_showLines) ...[
            Center(child: DottedLine()),
            StraightLine(offset: _lineOffset),
            Positioned(
              left: 20,
              right: 20,
              bottom: 90,
              child: Slider(
                value: _lineOffset,
                min: 0,
                max: 150,
                divisions: 150,
                label: _lineOffset.toStringAsFixed(0),
                onChanged: (value) {
                  setState(() {
                    _lineOffset = value;
                  });
                },
              ),
            ),

            Positioned(
              top: 40,
              left: 0,
              right: 0,
              child: Row(
                children: [
                  const SizedBox(width: 40),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black.withAlpha(153),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '${_lineOffset.toStringAsFixed(0)} px from center',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],

          Positioned(
            top: 40,
            right: 20,
            child: FloatingActionButton(
              mini: true,
              onPressed: () {
                setState(() {
                  _showLines = !_showLines;
                });
              },
              child: Icon(_showLines ? Icons.remove : Icons.add),
            ),
          ),
        ],
      ),
    );
  }
}

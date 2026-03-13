import 'dart:io';
import 'package:flutter/material.dart';
import 'package:camera/camera.dart';

class FaceCaptureDialog extends StatefulWidget {
  final Function(String imagePath) onCapture;

  const FaceCaptureDialog({super.key, required this.onCapture});

  @override
  State<FaceCaptureDialog> createState() => _FaceCaptureDialogState();
}

class _FaceCaptureDialogState extends State<FaceCaptureDialog>
    with SingleTickerProviderStateMixin {
  CameraController? controller;
  List<CameraDescription>? cameras;
  late AnimationController scanController;

  @override
  void initState() {
    super.initState();

    scanController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);


    initCamera();
  }

  Future<void> initCamera() async {
    cameras = await availableCameras();

    final front = cameras!.firstWhere(
          (cam) => cam.lensDirection == CameraLensDirection.front,
    );

    controller = CameraController(
      front,
      ResolutionPreset.medium,
    );

    await controller!.initialize();

    if (mounted) setState(() {});
  }

  Future<void> capture() async {
    final file = await controller!.takePicture();

    widget.onCapture(file.path);

    Navigator.pop(context);
  }

  @override
  void dispose() {
    controller?.dispose();
    scanController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (controller == null || !controller!.value.isInitialized) {
      return const Center(child: CircularProgressIndicator());
    }

    return Dialog(
      backgroundColor: Colors.transparent,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [

          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Stack(
              alignment: Alignment.center,
              children: [

                CameraPreview(controller!),

                // FACE FRAME
                Container(
                  width: 250,
                  height: 300,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.greenAccent, width: 3),
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),

                // SCAN LINE
                AnimatedBuilder(
                  animation: scanController,
                  builder: (context, child) {
                    return Positioned(
                      top: 50 + (200 * scanController.value),
                      child: Container(
                        width: 220,
                        height: 3,
                        color: Colors.greenAccent,
                      ),
                    );
                  },
                ),

              ],
            ),
          ),

          const SizedBox(height: 10),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              ElevatedButton(
                onPressed: capture,
                child: const Text("Capture"),
              ),

              const SizedBox(width: 20),

              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Cancel"),
              ),

            ],
          )
        ],
      ),
    );
  }
}
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';

class PlanEditorScreen extends StatelessWidget {
  final File? glbModel; // передающийся GLB-файл
  final String? glbAssetPath; // или путь к asset

  const PlanEditorScreen({super.key, this.glbModel, this.glbAssetPath});

  @override
  Widget build(BuildContext context) {
    String? src;

    if (glbModel != null) {
      src = glbModel!.uri.toString();
    } else if (glbAssetPath != null) {
      src = glbAssetPath!;
    }

    return Scaffold(
      appBar: AppBar(title: const Text("3D План (GLB)")),
      body: src == null
          ? const Center(child: Text("GLB модель не найдена"))
          : ModelViewer(
              src: src,
              ar: false,
              autoRotate: true,
              cameraControls: true,
              disableTap: false,
              autoRotateDelay: 0,
              interactionPrompt: InteractionPrompt.none,
              backgroundColor: Colors.white,
            ),
    );
  }
}

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'api_service.dart';
import 'plan_object.dart';

class PlanUploaderScreen extends StatefulWidget {
  final Function(List<PlanObject>) onAnalysisComplete;

  const PlanUploaderScreen({Key? key, required this.onAnalysisComplete})
    : super(key: key);

  @override
  State<PlanUploaderScreen> createState() => _PlanUploaderScreenState();
}

class _PlanUploaderScreenState extends State<PlanUploaderScreen> {
  File? _selectedImage;
  bool _loading = false;
  PlanResponse? _response;

  final ImagePicker _picker = ImagePicker();
  final ApiService _api = ApiService();

  Future<void> pickFromGallery() async {
    final img = await _picker.pickImage(source: ImageSource.gallery);

    if (img == null) return;

    setState(() {
      _selectedImage = File(img.path);
      _response = null;
    });
  }

  Future<void> pickFromCamera() async {
    final img = await _picker.pickImage(source: ImageSource.camera);

    if (img == null) return;

    setState(() {
      _selectedImage = File(img.path);
      _response = null;
    });
  }

  Future<void> sendToServer() async {
    if (_selectedImage == null) return;

    setState(() => _loading = true);

    final result = await _api.analyzePlanMock(_selectedImage!);

    setState(() {
      _loading = false;
      _response = result;
    });

    if (_response != null) {
      widget.onAnalysisComplete(_response!.objects);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Анализ плана квартиры")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            if (_selectedImage != null)
              Image.file(_selectedImage!, height: 200),

            const SizedBox(height: 12),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                ElevatedButton(
                  onPressed: pickFromGallery,
                  child: const Text("Галерея"),
                ),
                ElevatedButton(
                  onPressed: pickFromCamera,
                  child: const Text("Камера"),
                ),
              ],
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: sendToServer,
              child: const Text("Отправить"),
            ),

            const SizedBox(height: 20),

            if (_loading) const CircularProgressIndicator(),

            if (_response != null) Expanded(child: buildResults(_response!)),
          ],
        ),
      ),
    );
  }

  Widget buildResults(PlanResponse resp) {
    return ListView.builder(
      itemCount: resp.objects.length,
      itemBuilder: (_, i) {
        final obj = resp.objects[i];

        return Card(
          child: ListTile(
            title: Text("${obj.type.toUpperCase()} — ${obj.restrictions}"),
            subtitle: Text(
              "x: ${obj.x}, y: ${obj.y}\n"
              "length: ${obj.length}, height: ${obj.height}",
            ),
          ),
        );
      },
    );
  }
}

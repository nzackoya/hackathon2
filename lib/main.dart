import 'package:flutter/material.dart';
import 'image_picker_screen.dart'; // твой экран
import 'editor_screen.dart'; // редактор объектов
import 'plan_object.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const PlanApp());
}

class PlanApp extends StatelessWidget {
  const PlanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "AI План Квартиры",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  void openPicker(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PlanUploaderScreen(
          onAnalysisComplete: (List<PlanObject> objects) {
            // после анализа открываем редактор
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const PlanEditorScreen(
                  glbAssetPath: 'assets/model/plan.glb',
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("AI План Квартиры")),
      body: Center(
        child: IconButton(
          icon: const Icon(Icons.add_photo_alternate, size: 80),
          onPressed: () => openPicker(context),
        ),
      ),
    );
  }
}

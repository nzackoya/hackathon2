import 'package:flutter/material.dart';
import 'package:untitled/plan_object.dart';

class PlanPainter extends CustomPainter {
  final List<PlanObject> objects;
  final int? selectedIndex;

  PlanPainter({required this.objects, required this.selectedIndex});

  @override
  void paint(Canvas canvas, Size size) {
    for (int i = 0; i < objects.length; i++) {
      final obj = objects[i];
      final rect = Rect.fromLTWH(obj.x, obj.y, obj.length, obj.height);

      Paint paint = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3;

      switch (obj.type) {
        case "wall":
          paint.color = Colors.grey;
          break;
        case "door":
          paint.color = Colors.green;
          break;
        case "window":
          paint.color = Colors.blue;
          break;
        default:
          paint.color = Colors.black;
      }

      // если выбран — подсветить
      if (selectedIndex == i) {
        paint
          ..strokeWidth = 4
          ..color = Colors.orange;
      }

      // если запрещено — красная рамка
      if (obj.restrictions == "restricted") {
        paint
          ..strokeWidth = 4
          ..color = Colors.red;
      }

      canvas.drawRect(rect, paint);

      // подпись
      final textPainter = TextPainter(
        text: TextSpan(
          text: obj.type,
          style: const TextStyle(color: Colors.black, fontSize: 12),
        ),
        textDirection: TextDirection.ltr,
      );

      textPainter.layout();
      textPainter.paint(canvas, Offset(obj.x, obj.y - 15));
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

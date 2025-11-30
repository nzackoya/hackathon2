import 'dart:io';
import 'package:dio/dio.dart';
import 'plan_object.dart';

class ApiService {
  final Dio _dio = Dio();

  Future<PlanResponse> analyzePlanMock(File image) async {
    // Ждём 1 секунду как будто делаем реальный запрос
    await Future.delayed(const Duration(seconds: 1));

    // Возвращаем мок-данные
    const mockJson = {
      "objects": [
        {
          "x": 10,
          "y": 12,
          "length": 320,
          "height": 15,
          "type": "wall",
          "restrictions": "ok",
        },
        {
          "x": 50,
          "y": 100,
          "length": 90,
          "height": 210,
          "type": "door",
          "restrictions": "by_agreement",
        },
        {
          "x": 150,
          "y": 40,
          "length": 120,
          "height": 120,
          "type": "window",
          "restrictions": "restricted",
        },
      ],
    };

    return PlanResponse.fromJson(mockJson);
  }
}

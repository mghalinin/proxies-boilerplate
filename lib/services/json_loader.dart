import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/stage_model.dart';

class JsonLoader {
  static Future<List<Stage>> loadStages() async {
    try {
      final String response = await rootBundle.loadString('assets/stages.json');
      final data = json.decode(response);
      final List<dynamic> stagesJson = data['stages'];
      
      return stagesJson.map((json) => Stage.fromJson(json)).toList();
    } catch (e) {
      print('Error loading stages: $e');
      return [];
    }
  }
}
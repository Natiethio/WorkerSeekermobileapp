import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

import '../Config/api_config.dart';

import '../models/Allworkers.dart';
import '../models/CategoryWorkersResponse.dart';

final workerbycategory = Provider<CategoryWorker>((ref) {
  return CategoryWorker();
});

class CategoryWorker {
  Future<CategoryWorkersResponse> getWorkersByCategory(
      String categoryId,
      ) async {
    final url = Uri.parse(
      "${ApiConfig.baseUrl}/getworkersbycategory/$categoryId",
    );

    print("CATEGORY ID: $categoryId");
    print("REQUEST URL: $url");

    final response = await http.get(url);

    print("STATUS CODE: ${response.statusCode}");
    print("RESPONSE: ${response.body}");

    if (response.statusCode != 200) {
      throw Exception(
        "Failed to load workers: ${response.statusCode}",
      );
    }

    try {
      final Map<String, dynamic> data =
      jsonDecode(response.body);

      print("JSON decoded successfully");

      return CategoryWorkersResponse.fromJson(data);
    } catch (e, stackTrace) {
      print("JSON/MODEL ERROR: $e");
      print(stackTrace);

      throw Exception("Failed to parse category workers: $e");
    }
  }
}
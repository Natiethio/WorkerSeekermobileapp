import 'dart:convert';
import '../Config/api_config.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

import '../models/HomeResponse.dart';

final homeApiProviderAPI = Provider<HomeApi>((ref) {
  return HomeApi();
});

class HomeApi {
  Future<HomeResponse> getHomeData() async {
    final url = Uri.parse(
      "${ApiConfig.baseUrl}/home",
    );

    print("HOME API URL: $url");

    final response = await http.get(url);

    print("HOME API STATUS: ${response.statusCode}");
    print("HOME API RESPONSE: ${response.body}");

    if (response.statusCode != 200) {
      throw Exception(
        "Failed to load home data: ${response.statusCode}",
      );
    }

    try {
      final Map<String, dynamic> data =
      jsonDecode(response.body);

      return HomeResponse.fromJson(data);
    } catch (e, stackTrace) {
      print("HOME JSON ERROR: $e");
      print(stackTrace);

      throw Exception(
        "Failed to parse home data: $e",
      );
    }
  }
}

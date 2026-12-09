import 'dart:convert';
import '../Config/api_config.dart';

import 'package:http/http.dart' as http;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/Allworkers.dart';

final allworkerApiProvider = Provider<AllWorkerApi>((ref) {
  return AllWorkerApi();
});

class AllWorkerApi {
  Future<List<Allworkers>> getWorkers() async {
    final url = Uri.parse(
      "${ApiConfig.baseUrl}/getallworkers",
    );

    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception("Failed to load workers");
    }

    final List<dynamic> data = jsonDecode(response.body);

    return data
        .map((worker) => Allworkers.fromJson(worker))
        .toList();
  }
}




import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../Config/api_config.dart';

import '../models/WorkerDetail.dart';

final singleworkerApiProvider = Provider<SingleWorkerApi>((ref) {
  return SingleWorkerApi();
});

  class SingleWorkerApi {
  Future<WorkerDetail> getWorkerById(String workerId) async {
  final url = Uri.parse(
  "${ApiConfig.baseUrl}/getworker/$workerId",
  );

  final response = await http.get(url);

  if (response.statusCode != 200) {
  throw Exception("Failed to load worker");
  }

  final Map<String, dynamic> data = jsonDecode(response.body);

  return WorkerDetail.fromJson(data);
  }
}




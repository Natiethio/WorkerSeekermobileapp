import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../API/all_worker_api.dart';
import '../models/Allworkers.dart';

// final workerApiProvider = Provider<allworkerApiProvider>((ref) {
//   return WorkerApi();
// });

final workerProvider=
FutureProvider<List<Allworkers>>((ref) async {
  final api = ref.read(allworkerApiProvider);

  return api.getWorkers();
});
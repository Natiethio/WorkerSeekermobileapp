import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../API/single_worker_api.dart';
import '../models/WorkerDetail.dart';

final singleworkerprovider =
FutureProvider.family<WorkerDetail, String>((ref, workerId) async {
  final api = ref.read(singleworkerApiProvider);

  return api.getWorkerById(workerId);
});
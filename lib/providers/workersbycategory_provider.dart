import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../API/getWorkersByCategory_api.dart';
import '../models/Allworkers.dart';
import '../models/CategoryWorkersResponse.dart';

final workerbycategoryProvider =
FutureProvider.family<CategoryWorkersResponse, String>(
      (ref, categoryId) async {
    final api = ref.read(workerbycategory);

    return api.getWorkersByCategory(categoryId);
  },
);
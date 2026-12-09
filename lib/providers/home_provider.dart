import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../API/home_api.dart';
import '../models/HomeResponse.dart';


final homeProvider =
FutureProvider<HomeResponse>((ref) async {
  final api = ref.read(homeApiProviderAPI);

  return api.getHomeData();
}
);
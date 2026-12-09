import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../Models/auth_user.dart';
import '../Auth/auth_service.dart';

final authServiceProvider = Provider<AuthService>((ref) {
  return AuthService();
});

final loggedInUserProvider =
StateProvider<AuthUser?>((ref) => null);
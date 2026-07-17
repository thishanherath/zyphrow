import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/models/login_request.dart';
import '../data/models/user_model.dart';
import 'auth_repository_provider.dart';

final authProvider =
    AsyncNotifierProvider<AuthNotifier, UserModel?>(
  AuthNotifier.new,
);

class AuthNotifier extends AsyncNotifier<UserModel?> {

  @override
  Future<UserModel?> build() async {
    return null;
  }

  Future<void> login({
    required String email,
    required String password,
  }) async {

    state = const AsyncLoading();

    try {

      final repository =
          ref.read(authRepositoryProvider);

      final response =
          await repository.login(
        LoginRequest(
          email: email,
          password: password,
        ),
      );

      state = AsyncData(response.user);

    } catch (e) {

      state = AsyncError(
        e,
        StackTrace.current,
      );

    }
  }

  Future<void> logout() async {

    final repository =
        ref.read(authRepositoryProvider);

    await repository.logout();

    state = const AsyncData(null);

  }

}
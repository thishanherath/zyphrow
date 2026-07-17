import 'package:dio/dio.dart';
import 'package:frontend/features/auth/data/models/forgot_password_request.dart';
import 'package:frontend/features/auth/data/models/register_request.dart';

import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_endpoints.dart';
import '../../../../core/network/api_exception.dart';
import '../../../../core/storage/secure_storage_service.dart';

import '../models/login_request.dart';
import '../models/login_response.dart';

class AuthRepository {
  const AuthRepository();

  // ==========================
  // Login
  // ==========================

  Future<LoginResponse> login(
    LoginRequest request,
  ) async {
    try {
      final response = await ApiClient.dio.post(
        ApiEndpoints.login,
        data: request.toJson(),
      );

      final loginResponse = LoginResponse.fromJson(
        response.data,
      );

      await SecureStorageService.saveAccessToken(
        loginResponse.accessToken,
      );

      return loginResponse;
    } on DioException catch (e) {
      throw ApiException.fromDioException(e);
    }
  }

  // ==========================
  // Register
  // ==========================

  Future<void> register(
  RegisterRequest request,
) async {
  try {
    await ApiClient.dio.post(
      ApiEndpoints.register,
      data: request.toJson(),
    );
  } on DioException catch (e) {
    throw ApiException.fromDioException(e);
  }
}

  // ==========================
  // Forgot Password
  // ==========================

  Future<void> forgotPassword(
  ForgotPasswordRequest request,
) async {
  try {
    await ApiClient.dio.post(
      ApiEndpoints.forgotPassword,
      data: request.toJson(),
    );
  } on DioException catch (e) {
    throw ApiException.fromDioException(e);
  }
}

  // ==========================
  // Logout
  // ==========================

  Future<void> logout() async {
    await SecureStorageService.clear();
  }
}
import 'user_model.dart';

class LoginResponse {
  final bool success;
  final String message;
  final String accessToken;
  final String refreshToken;
  final UserModel user;

  const LoginResponse({
    required this.success,
    required this.message,
    required this.accessToken,
    required this.refreshToken,
    required this.user,
  });

  factory LoginResponse.fromJson(
    Map<String, dynamic> json,
  ) {
    return LoginResponse(
      success: json['success'] as bool,
      message: json['message'] as String,
      accessToken: json['accessToken'] as String,
      refreshToken: json['refreshToken'] as String,
      user: UserModel.fromJson(
        json['user'] as Map<String, dynamic>,
      ),
    );
  }
}
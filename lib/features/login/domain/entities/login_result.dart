import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_result.freezed.dart';

/// 登录结果（Freezed）
@freezed
abstract class LoginResult with _$LoginResult {
  const LoginResult._();

  const factory LoginResult({
    required bool success,
    required String token,
    required String userId,
  }) = _LoginResult;
}

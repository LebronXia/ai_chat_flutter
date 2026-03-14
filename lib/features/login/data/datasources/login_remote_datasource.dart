import 'package:injectable/injectable.dart';

import '../../domain/entities/login_result.dart';

/// 登录远程数据源（假接口）
@lazySingleton
class LoginRemoteDatasource {
  LoginRemoteDatasource();

  /// 发送验证码（假）
  Future<void> sendVerifyCode(String phone, String regionCode) async {
    await Future.delayed(const Duration(milliseconds: 500));
  }

  /// 手机号+验证码登录（假）
  Future<LoginResult> loginByPhone(
    String phone,
    String code,
    String regionCode,
  ) async {
    await Future.delayed(const Duration(milliseconds: 800));
    return LoginResult(
      success: true,
      token: 'fake_token_${phone}_${DateTime.now().millisecondsSinceEpoch}',
      userId: 'fake_user_$phone',
    );
  }
}

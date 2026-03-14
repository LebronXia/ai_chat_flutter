import '../entities/login_result.dart';

/// 登录仓储接口（domain 层）
abstract class LoginRepository {
  /// 发送验证码
  Future<void> sendVerifyCode(String phone, String regionCode);

  /// 手机号+验证码登录
  Future<LoginResult> loginByPhone(
    String phone,
    String code,
    String regionCode,
  );
}

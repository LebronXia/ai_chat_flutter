import 'package:injectable/injectable.dart';

import '../../domain/entities/login_result.dart';
import '../../domain/repositories/login_repository.dart';
import '../datasources/login_remote_datasource.dart';

/// 登录仓储实现：注入 Datasource，请求逻辑在此层
@LazySingleton(as: LoginRepository)
class LoginRepositoryImpl implements LoginRepository {
  LoginRepositoryImpl(this._datasource);

  final LoginRemoteDatasource _datasource;

  @override
  Future<void> sendVerifyCode(String phone, String regionCode) {
    return _datasource.sendVerifyCode(phone, regionCode);
  }

  @override
  Future<LoginResult> loginByPhone(
    String phone,
    String code,
    String regionCode,
  ) {
    return _datasource.loginByPhone(phone, code, regionCode);
  }
}

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../injection.dart';
import '../../domain/repositories/login_repository.dart';

part 'login_providers.g.dart';

/// 登录仓储 Provider（从 GetIt 注入）
@Riverpod(keepAlive: true)
LoginRepository loginRepository(Ref ref) {
  return getIt<LoginRepository>();
}

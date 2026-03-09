import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

import 'injection.config.dart';

/// 全局 GetIt 实例
final GetIt getIt = GetIt.instance;

/// 初始化依赖注入
@InjectableInit()
Future<void> configureDependencies() async => getIt.init();

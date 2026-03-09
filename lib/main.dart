import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'app/app.dart';
import 'core/utils/logger_util.dart';
import 'injection.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await _initApp();
  runApp(AiChatApp());
}

Future<void> _initApp() async {
  LoggerUtil.info('应用初始化开始...');
  await Hive.initFlutter();
  await configureDependencies();
  LoggerUtil.info('应用初始化完成');
}

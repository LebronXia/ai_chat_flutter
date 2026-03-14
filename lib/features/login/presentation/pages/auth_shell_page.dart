import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

/// 认证模块壳页，用于嵌套登录/注册子路由
@RoutePage()
class AuthShellPage extends StatelessWidget {
  const AuthShellPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const AutoRouter();
  }
}

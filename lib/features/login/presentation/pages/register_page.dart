import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

/// 注册页（占位）
@RoutePage()
class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(
          '注册页',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),
    );
  }
}

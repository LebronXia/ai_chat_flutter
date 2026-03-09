import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

/// 首页 — AI 引导对话页（占位）
@RoutePage()
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AI Chat'),
      ),
      body: const Center(
        child: Text('首页 — AI 引导对话页'),
      ),
    );
  }
}

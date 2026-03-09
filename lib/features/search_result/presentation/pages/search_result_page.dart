import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

/// 搜索结果页（占位）
@RoutePage()
class SearchResultPage extends StatelessWidget {
  final String sessionId;

  const SearchResultPage({super.key, required this.sessionId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('搜索结果'),
      ),
      body: const Center(
        child: Text('搜索结果展示页'),
      ),
    );
  }
}

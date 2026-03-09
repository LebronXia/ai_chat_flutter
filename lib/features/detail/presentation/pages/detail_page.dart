import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

/// 详情页（占位）
@RoutePage()
class DetailPage extends StatelessWidget {
  final String itemId;

  const DetailPage({super.key, required this.itemId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('详情'),
      ),
      body: const Center(
        child: Text('详情页'),
      ),
    );
  }
}

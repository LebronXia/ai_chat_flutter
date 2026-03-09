import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

/// AI 对话页（占位）
@RoutePage()
class ChatPage extends StatelessWidget {
  final String? topicId;

  const ChatPage({super.key, this.topicId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AI 对话'),
      ),
      body: const Center(
        child: Text('对话交互页'),
      ),
    );
  }
}

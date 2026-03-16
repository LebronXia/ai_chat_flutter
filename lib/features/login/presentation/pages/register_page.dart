import 'package:ai_chat_flutter/resource/colors.gen.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../resource/assets.gen.dart';

/// 注册页（占位）
@RoutePage()
class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<StatefulWidget> createState() {
    return _reigisterPageState();
  }
}

class _reigisterPageState extends State<RegisterPage> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Center(child: Text("完善资料"))),
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(color: Colors.amberAccent),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 12),
                Center(
                  child: Container(
                    decoration: BoxDecoration(color: Colors.blue, borderRadius: BorderRadius.circular(12),),
                    padding: EdgeInsets.fromLTRB(16, 14, 16, 14),
                    child: Text("填写真是信息，为你"),
                  ),
                ),

                const SizedBox(height: 24),
                Center(
                  child: Stack(
                    alignment:Alignment.center,
                    children: [
                      Image(
                        image: AssetImage(
                          "assets/images/icon_empty_avatar.png",
                        ),
                        width: 80,
                        height: 80,
                      ),
                      Positioned(
                        right: 0,
                        bottom: 0,
                        child: Assets.images.iconPhotoAction.image(
                            width: 24,
                            height: 24,
                        ),
                      )

                    ],
                  ),
                ),
                const SizedBox(height: 38),
                Text(
                  "昵称",
                  style: TextStyle(fontSize: 14, color: Colors.black),
                  textAlign: TextAlign.start,
                ),
                const SizedBox(height: 12),
                _buildNameFiled(),
                const SizedBox(height: 12),
                _buildSexPlace(),
                const SizedBox(height: 12),
                _buildAgePlace(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

Widget _buildNameFiled() {
  return Container(
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
    ),
    child: TextField(
      decoration: InputDecoration(
        hintText: "取个有吸引力的昵称",
        hintStyle: TextStyle(color: Colors.blueGrey, fontSize: 16),
        border: InputBorder.none,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        suffixIcon: Padding(
          padding: const EdgeInsets.only(left: 12, right: 18),
          child: Assets.images.iconRefreshName.image(width: 24, height: 24),
        ),
      ),
    ),
  );
}

Widget _buildSexPlace() {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        "性别",
        style: TextStyle(fontSize: 14, color: Colors.black),
        textAlign: TextAlign.start,
      ),
      const SizedBox(height: 12),
      Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(
            height: 48,
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.red,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.male, size: 20),
                const SizedBox(width: 6),
                Text(
                  "男",
                  style: TextStyle(fontSize: 15, color: Colors.grey.shade600),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Container(
            height: 48,
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.red,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.male, size: 20),
                const SizedBox(width: 6),
                Text(
                  "女",
                  style: TextStyle(fontSize: 15, color: Colors.grey.shade600),
                ),
              ],
            ),
          ),
        ],
      ),
    ],
  );
}

Widget _buildAgePlace() {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        "年龄",
        style: TextStyle(fontSize: 14, color: Colors.black),
        textAlign: TextAlign.start,
      ),
      const SizedBox(height: 8),
      Row(
        children: [
          Expanded(flex: 3, child: _buildDropdown()),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 6),
            child: Text("年", style: TextStyle(fontSize: 14)),
          ),
          Expanded(flex: 3, child: _buildDropdown()),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 6),
            child: Text("月", style: TextStyle(fontSize: 14)),
          ),
          Expanded(flex: 3, child: _buildDropdown()),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 6),
            child: Text("日", style: TextStyle(fontSize: 14)),
          ),
        ],
      ),
    ],
  );
}

Widget _buildDropdown() {
  return Container(
    height: 48,
    padding: const EdgeInsets.symmetric(horizontal: 12),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(8),
      color: Colors.blue,
    ),
    child: Center(
      child: Text(
        "2000",
        style: TextStyle(fontSize: 14, color: Colors.black87),
      ),
    ),
  );
}

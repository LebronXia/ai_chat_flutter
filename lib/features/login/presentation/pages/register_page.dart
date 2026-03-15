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
                Padding(
                  padding: EdgeInsets.fromLTRB(16, 14, 16, 14),
                  child: Text("填写真是信息，为你"),
                ),
                const SizedBox(height: 24),
                Center(child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Image(
                      image: AssetImage("assets/images/icon_empty_avatar.png"),
                      width: 80,
                      height: 80,
                    ),
                    Assets.images.iconPhotoAction.image(width: 24, height: 24),
                  ],
                )),
                const SizedBox(height: 38),
                Text(
                  "昵称",
                  style: TextStyle(fontSize: 14, color: Colors.black),
                  textAlign: TextAlign.start,
                ),
                const SizedBox(height: 12),
                _buildNameFiled(),
                Text(
                  "性别",
                  style: TextStyle(fontSize: 14, color: Colors.black),
                  textAlign: TextAlign.start,
                ),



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
        borderRadius: BorderRadius.circular(12)
    ),
    child: TextField(
      decoration: InputDecoration(
          hintText: "取个有吸引力的昵称",
          hintStyle: TextStyle(color: Colors.blueGrey, fontSize: 16),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
              horizontal: 16, vertical: 14),
          suffixIcon: Padding(
            padding: const EdgeInsets.only(left: 12, right: 18),
            child: Assets.images.iconRefreshName.image(
              width: 24, height: 24
            ))

      ),
    ),
  );
}

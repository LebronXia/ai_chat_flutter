import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/router/app_router.dart';
import '../providers/login_providers.dart';

/// 登录页 — 手机号+验证码，紫色渐变风格
@RoutePage()
class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final _phoneController = TextEditingController();
  final _codeController = TextEditingController();

  static const _loginPurple = Color(0xFF8A2BE2);
  static const _gradientTop = Color(0xFFE6E6FA);
  static const _gradientBottom = Color(0xFFFFFFFF);
  static const _circleBg = Color(0xFFF0E6FF);
  static const _hintGray = Color(0xFF9E9E9E);
  static const _linkPurple = Color(0xFF7B1FA2);

  bool _agreed = true;
  int _countdown = 0;
  Timer? _timer;
  bool _loading = false;

  @override
  void dispose() {
    _phoneController.dispose();
    _codeController.dispose();
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _sendCode() async {
    if (_countdown > 0) return;
    final phone = _phoneController.text.trim();
    if (phone.isEmpty) return;
    setState(() => _loading = true);
    final repo = ref.read(loginRepositoryProvider);
    try {
      await repo.sendVerifyCode(phone, '86');
      setState(() {
        _countdown = 60;
        _loading = false;
      });
      _timer?.cancel();
      _timer = Timer.periodic(const Duration(seconds: 1), (_) {
        setState(() {
          if (_countdown <= 1) {
            _timer?.cancel();
            _countdown = 0;
          } else {
            _countdown--;
          }
        });
      });
    } catch (_) {
      setState(() => _loading = false);
    }
  }

  Future<void> _login() async {
    AutoRouter.of(context).navigate(const RegisterRoute());
    // if (!_agreed) return;
    // final phone = _phoneController.text.trim();
    // final code = _codeController.text.trim();
    // if (phone.isEmpty || code.isEmpty) return;
    // setState(() => _loading = true);
    // final repo = ref.read(loginRepositoryProvider);
    // try {
    //   final result = await repo.loginByPhone(phone, code, '86');
    //   if (result.success && mounted) {
    //     context.router.replaceAll([const HomeRoute()]);
    //     if (context.mounted) {
    //       ScaffoldMessenger.of(context).showSnackBar(
    //         SnackBar(content: Text('登录成功: ${result.userId}')),
    //       );
    //     }
    //   }
    // } catch (_) {
    //   if (mounted) {
    //     ScaffoldMessenger.of(context).showSnackBar(
    //       const SnackBar(content: Text('登录失败')),
    //     );
    //   }
    // } finally {
    //   if (mounted) setState(() => _loading = false);
    // }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [_gradientTop, _gradientBottom],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                const SizedBox(height: 48),
                _buildTopCircle(),
                const SizedBox(height: 40),
                _buildPhoneField(),
                const SizedBox(height: 16),
                _buildCodeField(),
                const SizedBox(height: 24),
                _buildLoginButton(),
                const SizedBox(height: 32),
                _buildThirdParty(),
                const SizedBox(height: 24),
                _buildAgreement(),
                const SizedBox(height: 32),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTopCircle() {
    return Container(
      width: 88,
      height: 88,
      decoration: BoxDecoration(
        color: _circleBg,
        shape: BoxShape.circle,
      ),
    );
  }

  Widget _buildPhoneField() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: TextField(
        controller: _phoneController,
        keyboardType: TextInputType.phone,
        decoration: InputDecoration(
          hintText: '请输入你的手机号',
          hintStyle: TextStyle(color: _hintGray, fontSize: 15),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          prefixIcon: Padding(
            padding: const EdgeInsets.only(left: 12, right: 8),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('+86', style: TextStyle(color: Colors.grey.shade700, fontSize: 15)),
                const SizedBox(width: 4),
                Icon(Icons.arrow_drop_down, color: Colors.grey.shade600, size: 20),
              ],
            ),
          ),
          prefixIconConstraints: const BoxConstraints(minWidth: 0, minHeight: 0),
        ),
      ),
    );
  }

  Widget _buildCodeField() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: TextField(
        controller: _codeController,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          hintText: '请输入验证码',
          hintStyle: TextStyle(color: _hintGray, fontSize: 15),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          suffixIcon: Padding(
            padding: const EdgeInsets.only(right: 8),
            child: TextButton(
              onPressed: _countdown > 0 || _loading ? null : _sendCode,
              style: TextButton.styleFrom(
                foregroundColor: _loginPurple,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: Text(
                _countdown > 0 ? '重新获取 ($_countdown s)' : '获取验证码',
                style: TextStyle(
                  fontSize: 13,
                  color: _countdown > 0 ? _hintGray : _loginPurple,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLoginButton() {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: ElevatedButton(
        onPressed: _loading ? null : _login,
        style: ElevatedButton.styleFrom(
          backgroundColor: _loginPurple,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: _loading
            ? const SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
              )
            : const Text('登录'),
      ),
    );
  }

  Widget _buildThirdParty() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _thirdPartyIcon(Icons.chat, const Color(0xFF07C160)),
        const SizedBox(width: 40),
        _thirdPartyIcon(Icons.chat_bubble_outline, const Color(0xFF12B7F5)),
        const SizedBox(width: 40),
        Icon(Icons.apple, size: 28, color: Colors.grey.shade800),
      ],
    );
  }

  Widget _thirdPartyIcon(IconData icon, Color color) {
    return Icon(icon, size: 28, color: color);
  }

  Widget _buildAgreement() {
    return InkWell(
      onTap: () => setState(() => _agreed = !_agreed),
      borderRadius: BorderRadius.circular(4),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              _agreed ? Icons.check_circle : Icons.radio_button_unchecked,
              size: 18,
              color: _agreed ? _linkPurple : _hintGray,
            ),
            const SizedBox(width: 6),
            Wrap(
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text('已阅读并同意', style: TextStyle(color: _hintGray, fontSize: 12)),
                GestureDetector(
                  onTap: () {},
                  child: Text('《用户协议》', style: TextStyle(color: _linkPurple, fontSize: 12)),
                ),
                Text('和', style: TextStyle(color: _hintGray, fontSize: 12)),
                GestureDetector(
                  onTap: () {},
                  child: Text('《隐私政策》', style: TextStyle(color: _linkPurple, fontSize: 12)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

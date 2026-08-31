import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/gradient_blob_background.dart';
import '../widgets/primary_cta_button.dart';
import 'admin_dashboard_screen.dart';

/// 관리자 전용 로그인 화면 (간단한 비밀번호 보호)
///
/// 실제 배포 시에는 이 비밀번호를 부장/지도교사만 공유하도록 안내하세요.
class AdminLoginScreen extends StatefulWidget {
  const AdminLoginScreen({super.key});

  @override
  State<AdminLoginScreen> createState() => _AdminLoginScreenState();
}

class _AdminLoginScreenState extends State<AdminLoginScreen> {
  static const String _adminPassword = 'mice2025';

  final _controller = TextEditingController();
  String? _error;
  bool _obscure = true;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _tryLogin() {
    if (_controller.text.trim() == _adminPassword) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const AdminDashboardScreen()),
      );
    } else {
      setState(() => _error = '비밀번호가 올바르지 않아요. 다시 확인해주세요.');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GradientBlobBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white),
                    ),
                  ],
                ),
                const Spacer(),
                Container(
                  width: 84,
                  height: 84,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: AppColors.purplePinkGradient,
                  ),
                  child: const Center(
                    child: Icon(Icons.admin_panel_settings_rounded,
                        color: Colors.white, size: 42),
                  ),
                ),
                const SizedBox(height: 22),
                const Text(
                  '관리자 로그인',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                    fontSize: 22,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '지원자 목록은 동아리 담당자만 확인할 수 있어요',
                  style: TextStyle(color: Colors.white.withValues(alpha: 0.55), fontSize: 13),
                ),
                const SizedBox(height: 32),
                TextField(
                  controller: _controller,
                  obscureText: _obscure,
                  style: const TextStyle(color: Colors.white),
                  onSubmitted: (_) => _tryLogin(),
                  decoration: InputDecoration(
                    hintText: '비밀번호 입력',
                    errorText: _error,
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscure ? Icons.visibility_off_rounded : Icons.visibility_rounded,
                        color: Colors.white.withValues(alpha: 0.5),
                      ),
                      onPressed: () => setState(() => _obscure = !_obscure),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                PrimaryCtaButton(
                  label: '로그인',
                  icon: Icons.login_rounded,
                  onPressed: _tryLogin,
                ),
                const Spacer(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

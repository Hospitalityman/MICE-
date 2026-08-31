import 'package:flutter/material.dart';
import '../models/department.dart';
import '../theme/app_theme.dart';
import '../widgets/gradient_blob_background.dart';
import '../widgets/sparkle_badge.dart';
import '../widgets/department_card.dart';
import '../widgets/primary_cta_button.dart';
import 'department_detail_screen.dart';
import 'application_form_screen.dart';
import 'admin_login_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GradientBlobBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildTopBar(context),
                const SizedBox(height: 28),
                _buildHero(context),
                const SizedBox(height: 28),
                _buildStatsRow(context),
                const SizedBox(height: 36),
                _buildSectionTitle('🔥 우리 부서를 소개해요', '3개의 팀, 각자의 매력을 확인해보세요'),
                const SizedBox(height: 16),
                ...Department.all.map(
                  (d) => Padding(
                    padding: const EdgeInsets.only(bottom: 14),
                    child: DepartmentCard(
                      department: d,
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => DepartmentDetailScreen(department: d),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                _buildWhyJoinCard(context),
                const SizedBox(height: 32),
                PrimaryCtaButton(
                  label: '지금 바로 지원하기',
                  icon: Icons.rocket_launch_rounded,
                  height: 62,
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const ApplicationFormScreen(),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Center(
                  child: Text(
                    '인원 제한 없이 지원한 모두를 기다리고 있어요 💌',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.5),
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            gradient: AppColors.purplePinkGradient,
          ),
          child: const Center(
            child: Text('📣', style: TextStyle(fontSize: 22)),
          ),
        ),
        const SizedBox(width: 12),
        const Expanded(
          child: Text(
            'MICE 관광과\n홍보기자단',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w800,
              fontSize: 15,
              height: 1.15,
            ),
          ),
        ),
        const SparkleBadge(text: '추가모집 OPEN', color: AppColors.yellow),
        IconButton(
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AdminLoginScreen()),
          ),
          icon: Icon(
            Icons.admin_panel_settings_outlined,
            color: Colors.white.withValues(alpha: 0.35),
            size: 20,
          ),
          tooltip: '관리자',
        ),
      ],
    );
  }

  Widget _buildHero(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 32, 24, 32),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(32),
        gradient: AppColors.heroGradient,
        boxShadow: [
          BoxShadow(
            color: AppColors.purple.withValues(alpha: 0.4),
            blurRadius: 30,
            offset: const Offset(0, 16),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.auto_awesome, color: Colors.white.withValues(alpha: 0.9), size: 18),
              const SizedBox(width: 6),
              Text(
                'REELS · SHORTS · CONTENTS CREW',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.9),
                  fontWeight: FontWeight.w700,
                  fontSize: 11,
                  letterSpacing: 1.2,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          const Text(
            '너의 끼와 감각,\n지금 보여줄 시간!',
            style: TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.w900,
              height: 1.25,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'MICE 관광과를 알리는 릴스·숏폼 콘텐츠를 함께 만들 새로운 기자단을 찾습니다.\n경험이 없어도 괜찮아요, 열정만 있으면 충분해요!',
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.92),
              fontSize: 13.5,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsRow(BuildContext context) {
    final stats = [
      ('3', '개 부서'),
      ('제한없음', '모집 인원'),
      ('누구나', '지원 가능'),
    ];
    return Row(
      children: stats
          .map(
            (s) => Expanded(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 4),
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.06),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
                ),
                child: Column(
                  children: [
                    Text(
                      s.$1,
                      style: const TextStyle(
                        color: AppColors.yellow,
                        fontWeight: FontWeight.w900,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      s.$2,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.6),
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          )
          .toList(),
    );
  }

  Widget _buildSectionTitle(String title, String subtitle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w800,
            fontSize: 19,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          subtitle,
          style: TextStyle(color: Colors.white.withValues(alpha: 0.55), fontSize: 13),
        ),
      ],
    );
  }

  Widget _buildWhyJoinCard(BuildContext context) {
    final points = [
      ('🎓', '스펙 그 이상', '생기부에 남는 특별한 활동 경험'),
      ('🤝', '함께 성장', '경험 없어도 배우며 함께 크는 팀'),
      ('📱', '내 SNS 감각', 'SNS 좋아하는 사람에게 딱 맞는 활동'),
    ];
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        color: Colors.white.withValues(alpha: 0.05),
        border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '💬 이런 친구들에게 추천해요',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w800,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 16),
          ...points.map(
            (p) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(p.$1, style: const TextStyle(fontSize: 20)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          p.$2,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                          ),
                        ),
                        Text(
                          p.$3,
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.55),
                            fontSize: 12.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

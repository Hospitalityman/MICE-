import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

enum DepartmentId { cast, film, design }

class Department {
  final DepartmentId id;
  final String name;
  final String shortTag;
  final String emoji;
  final IconData icon;
  final Color color;
  final Color colorLight;
  final List<Color> gradient;
  final String tagline;
  final String description;
  final List<String> tasks;
  final List<String> idealFor;
  final String encourageMessage;

  const Department({
    required this.id,
    required this.name,
    required this.shortTag,
    required this.emoji,
    required this.icon,
    required this.color,
    required this.colorLight,
    required this.gradient,
    required this.tagline,
    required this.description,
    required this.tasks,
    required this.idealFor,
    required this.encourageMessage,
  });

  static const List<Department> all = [
    Department(
      id: DepartmentId.cast,
      name: '출연팀',
      shortTag: 'CAST',
      emoji: '🎤',
      icon: Icons.auto_awesome,
      color: AppColors.castTeam,
      colorLight: AppColors.castTeamLight,
      gradient: [Color(0xFFFF3D8A), Color(0xFFFF7AC0)],
      tagline: '카메라 앞의 주인공, 바로 너!',
      description:
          '릴스와 숏폼 영상 속에서 직접 얼굴을 비추며 MICE 관광과의 매력을 전달하는 팀이에요. '
          '끼와 매력을 마음껏 발산하고 싶은 친구들을 기다리고 있어요!',
      tasks: [
        '릴스 · 숏폼 영상 출연 및 연기',
        '컨셉에 맞는 멘트 전달 및 애드리브',
        '촬영 아이디어 및 대본 회의 참여',
      ],
      idealFor: [
        '카메라 노출에 부담이 없는 친구',
        '끼와 표현력이 넘치는 친구',
        '사람들 앞에서 밝은 에너지를 보여줄 수 있는 친구',
      ],
      encourageMessage: '완벽한 스킬보다 중요한 건 너의 매력과 자신감! 지금 그대로 지원해도 충분해요 ✨',
    ),
    Department(
      id: DepartmentId.film,
      name: '촬영팀',
      shortTag: 'FILM',
      emoji: '🎬',
      icon: Icons.videocam_rounded,
      color: AppColors.filmTeam,
      colorLight: AppColors.filmTeamLight,
      gradient: [Color(0xFF3D9BFF), Color(0xFF4DD4FF)],
      tagline: '보이는 모든 순간을 담다',
      description:
          '릴스와 숏폼 영상의 구도와 앵글을 책임지는 팀이에요. '
          '경험이 없어도 전혀 괜찮아요 — 함께 배우면서 성장할 수 있어요!',
      tasks: [
        '릴스 · 숏폼 영상 촬영 및 구도 설정',
        '스마트폰 · 카메라를 활용한 촬영',
        '촬영 장비 및 컷 편집 아이디어 회의',
      ],
      idealFor: [
        '사진이나 영상 찍는 걸 좋아하는 친구',
        '구도 감각을 키워보고 싶은 친구',
        '경험이 없어도 배우고 싶은 마음이 있는 친구 (완전 환영!)',
      ],
      encourageMessage: '경험이 없다고 겁먹지 마세요! 배우고 싶은 마음이면 충분해요, 하나씩 같이 배워가요 📷',
    ),
    Department(
      id: DepartmentId.design,
      name: '제작팀',
      shortTag: 'DESIGN',
      emoji: '🎨',
      icon: Icons.design_services_rounded,
      color: AppColors.designTeam,
      colorLight: AppColors.designTeamLight,
      gradient: [Color(0xFFFFC93D), Color(0xFFFF8A3D)],
      tagline: '기록하고, 디자인하고, 완성하다',
      description:
          '인스타그램 카드뉴스와 포스터를 디자인하고, 동아리 회의록을 정리하는 팀이에요. '
          '꼼꼼함과 디자인 감각을 발휘해보고 싶은 친구들에게 딱이에요.',
      tasks: [
        '인스타그램 카드뉴스 제작',
        '홍보 포스터 디자인',
        '동아리 회의록 작성 및 정리',
      ],
      idealFor: [
        '디자인 툴(미리캔버스, 캔바 등)에 관심 있는 친구',
        '꼼꼼하고 기록을 잘 정리하는 친구',
        '카드뉴스 · 포스터 제작에 흥미가 있는 친구',
      ],
      encourageMessage: '툴 사용법은 몰라도 괜찮아요! 센스와 열정만 있다면 충분히 지원할 수 있어요 🖌️',
    ),
  ];

  static Department byId(DepartmentId id) =>
      all.firstWhere((d) => d.id == id);
}

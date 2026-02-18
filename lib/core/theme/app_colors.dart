import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppColors {
  AppColors._(); // 인스턴스 생성 금지

  // 핑크 헤더 & 브랜드 컬러
  static const Color pinkHeader = Color(0xFFF48FB1);
  static const Color pinkDark   = Color(0xFFC2185B);
  static const Color pinkLight  = Color(0xFFFCE4EC);
  static const Color background = Color(0xFFF8F0F4);

  // 기록 카드 배경
  static const Color darkCard   = Color(0xFF2C2C2C);

  // 차트 컬러
  static const Color chartPurple= Color(0xFF7B52AB);
  static const Color chartLavend= Color(0xFFC9A7E8);

  // 상세 화면 박스 (적갈색)
  static const Color rust       = Color(0xFF8B4149);

  // 태그 컬러 목록
  static const List<Color> tagColors = [
    Color(0xFFF48FB1), // 핑크
    Color(0xFF7B52AB), // 퍼플
    Color(0xFF64B5F6), // 블루
    Color(0xFF81C784), // 그린
  ];
}
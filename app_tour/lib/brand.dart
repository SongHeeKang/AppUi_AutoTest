import 'package:flutter/material.dart';

/// 경조사 장부 앱에서 쓰는 색 (실제 앱 화면에서 뽑은 값).
abstract final class Brand {
  static const accent = Color(0xFF2563EB); // 앱 기본 파랑 (받음 · 버튼)
  static const coral = Color(0xFFD7562B); // 보냄
  static const spot = Color(0xFFFFB020); // 투어 강조 테두리
  static const ink = Color(0xFF1F2430);
  static const muted = Color(0xFF6B7280);
  static const line = Color(0xFFE5E7EB);
  static const canvas = Color(0xFFF4F6FA);
  static const tipBg = Color(0xFFFFF4EC);

  static ThemeData theme() => ThemeData(
        useMaterial3: true,
        fontFamily: 'NotoSansKR',
        colorScheme: ColorScheme.fromSeed(seedColor: accent, primary: accent),
        scaffoldBackgroundColor: canvas,
      );
}

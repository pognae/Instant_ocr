import 'package:flutter/material.dart';

class QuickOCRStyle {
  // 메인 액션 버튼 (촬영 버튼) - 크고 직관적으로
  static final cameraButtonStyle = ElevatedButton.styleFrom(
    backgroundColor: const Color(0xFF1C1C1E),
    foregroundColor: Colors.white,
    minimumSize: const Size(double.infinity, 64),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    elevation: 0,
  );

  static final secondaryButtonStyle = ElevatedButton.styleFrom(
    backgroundColor: Colors.grey.shade200,
    foregroundColor: Colors.black87,
    minimumSize: const Size(double.infinity, 64),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    elevation: 0,
  );

  // 추출된 텍스트 프리뷰 영역 (글래스모피즘 적용)
  static final previewDecoration = BoxDecoration(
    color: Colors.black.withOpacity(0.05),
    borderRadius: BorderRadius.circular(12),
    border: Border.all(color: Colors.black12),
  );

  static final appBarTheme = const AppBarTheme(
    backgroundColor: Colors.white,
    foregroundColor: Colors.black,
    elevation: 0,
    centerTitle: true,
    titleTextStyle: TextStyle(
      color: Colors.black,
      fontSize: 20,
      fontWeight: FontWeight.w600,
    ),
  );
}

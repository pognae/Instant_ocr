"Flutter와 google_ml_kit를 사용하여 'QuickOCR' 앱을 만들어줘. 이 앱의 핵심은 '사진 촬영 후 즉시 복사'야.

1. [메인 로직]: 사용자가 사진을 찍거나 갤러리에서 선택하면, 즉시 텍스트를 추출해. 추출이 완료되는 순간 별도의 버튼 클릭 없이도 자동으로 스마트폰 클립보드에 텍스트가 복사되어야 하고, 화면 하단에 '텍스트가 클립보드에 복사되었습니다'라는 스낵바를 띄워줘.
2. [파일 생성]: 추출된 텍스트를 result.txt 파일로 내부 저장소에 즉시 생성하고, 사용자가 '공유' 버튼을 누르면 이 파일을 바로 전송할 수 있게 구현해줘.
3. [UI 디자인]: 첨부했던 이미지(Apple 스타일)처럼 아주 깔끔한 화이트 테마를 적용해줘. 화면 중앙에는 추출된 텍스트를 미리 볼 수 있는 영역을 두고, 하단에는 검정색 대형 '사진 찍기' 버튼을 배치해줘.
// 이 스타일 코드를 커서에게 학습시켜 UI의 일관성을 유지하세요.
class QuickOCRStyle {
  // 메인 액션 버튼 (촬영 버튼) - 크고 직관적으로
  static final cameraButtonStyle = ElevatedButton.styleFrom(
    backgroundColor: Color(0xFF1C1C1E),
    foregroundColor: Colors.white,
    minimumSize: Size(double.infinity, 64),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
  );

  // 추출된 텍스트 프리뷰 영역 (글래스모피즘 적용)
  static final previewDecoration = BoxDecoration(
    color: Colors.black.withOpacity(0.05),
    borderRadius: BorderRadius.circular(12),
    border: Border.all(color: Colors.black12),
  );
}

4. [수익화]: 화면 최하단에 AdMob 배너 광고 영역(60px)을 확보하고, 광고 제거 인앱 결제를 위한 'Remove Ads' 버튼을 설정 메뉴에 추가해줘."
5. 스킬파일을 만들고, 모든 작업은 리드미파일에 기록해줘. 실행방법도 리드미에 기록해줘
# QuickOCR Skill Documentation

이 문서는 QuickOCR 앱의 동작 원리와 구조에 대한 개발자 지침서(Skill file)입니다.

## 1. 아키텍처 개요

QuickOCR은 **화면(UI) 계층**과 **비즈니스 로직(Service) 계층**을 분리하여 구현되었습니다.

- **UI**: `HomeScreen`, `SettingsScreen`
- **Service**: `OcrService`, `FileService`
- **Styling**: `QuickOCRStyle` (단일 진실 공급원으로 작용)

## 2. 주요 서비스 설명

### `OcrService` (`lib/services/ocr_service.dart`)
Google ML Kit(`google_ml_kit`)의 `TextRecognizer` 인스턴스를 관리합니다. 
`image_picker`를 통해 XFile을 얻으면 `InputImage.fromFilePath`를 통해 모델에 입력하고, 추출된 텍스트(`RecognizedText.text`)를 반환합니다.
자원 누수를 방지하기 위해 사용이 끝나면 반드시 `dispose()`를 호출해야 합니다.

### `FileService` (`lib/services/file_service.dart`)
`path_provider`를 통해 앱 전용 문서를 저장할 디렉토리를 가져온 후, `result.txt`로 텍스트를 작성합니다.
`share_plus`를 사용해 파일이나 텍스트를 시스템 공유 다이얼로그로 내보냅니다.

## 3. 핵심 상호작용 (Main Flow)

1. 사용자가 `HomeScreen`에서 "사진 찍기" 버튼 클릭 -> `_processImage(ImageSource.camera)` 호출
2. 상태가 `_isLoading = true`로 변경되며 프로그레스 바 표시
3. `OcrService`가 구동되어 사진 캡처 후 텍스트 추출 완료
4. 추출 성공 시 `Clipboard.setData`를 통해 클립보드 자동 복사
5. `ScaffoldMessenger`를 통해 텍스트 복사 안내 스낵바 표시
6. `FileService`를 통해 `result.txt`에 추출 결과 자동 저장
7. 상태 업데이트: 추출된 텍스트 화면에 렌더링 및 `_isLoading = false`

## 4. 모네타이징 (Monetization)

- **AdMob**: `HomeScreen` 하단에 `BannerAd` 인스턴스를 초기화하여 띄웁니다. Android와 iOS 각각의 테스트 배너 ID가 `_initAd()` 메서드에 하드코딩 되어있습니다. 실제 배포 시에는 반드시 프로덕션 ID로 교체해야 합니다.
- **In-App Purchase**: `SettingsScreen`에 광고 제거 메뉴가 있습니다. 현재는 껍데기 UI와 스낵바만 표시되도록 Mock 처리되어 있으며, 추후 `in_app_purchase` 라이브러리를 활용해 실제 결제 플로우를 연결해야 합니다.

## 5. UI 가이드라인

- **QuickOCRStyle**: 글래스모피즘 효과는 `PreviewDecoration`에 `Colors.black.withOpacity(0.05)`와 Border를 조합하여 구현되었습니다. 메인 버튼은 Apple 스타일을 차용하여 대비가 높은 검정색(`0xFF1C1C1E`)을 배경으로, 모서리 반경(16)을 주었습니다.

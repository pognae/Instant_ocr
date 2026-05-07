# QuickOCR

QuickOCR은 사용자가 사진을 촬영하거나 갤러리에서 이미지를 선택하면, 이미지 내의 텍스트를 즉시 추출하여 클립보드에 복사하고, 텍스트 파일(`result.txt`)로 저장하여 쉽게 공유할 수 있도록 돕는 유틸리티 앱입니다.

## 핵심 기능

1. **즉각적인 텍스트 추출 (OCR)**: Google ML Kit를 사용하여 빠르고 정확하게 텍스트를 추출합니다.
2. **자동 클립보드 복사**: 추출 완료 즉시 스마트폰 클립보드에 텍스트가 자동 복사되며, 하단 스낵바로 안내를 제공합니다.
3. **파일 생성 및 공유**: 추출된 텍스트는 내부 저장소에 `result.txt`로 즉시 저장되며, 상단 공유 버튼을 통해 다른 앱이나 사용자에게 전달할 수 있습니다.
4. **깔끔한 UI 디자인**: Apple 스타일의 화이트 테마 및 글래스모피즘 효과가 적용된 텍스트 프리뷰 영역과 큼직한 버튼들을 제공합니다.
5. **수익화 및 광고 제거**: 하단 AdMob 배너 광고가 있으며, 설정 메뉴를 통해 인앱 결제(In-App Purchase)로 광고를 제거할 수 있는 기능을 포함하고 있습니다.

## 시작하기

이 프로젝트는 Flutter 프레임워크를 기반으로 합니다. 프로젝트를 실행하기 위한 요구 사항은 다음과 같습니다.

### 필수 항목
- Flutter SDK (버전 3.3.0 이상 권장)
- Android Studio 또는 Xcode (에뮬레이터/시뮬레이터용)
- CocoaPods (iOS 빌드 시)

### 실행 방법

1. 의존성 패키지를 설치합니다:
   ```bash
   flutter pub get
   ```

2. iOS 기기에서 실행할 경우 CocoaPods 설정을 진행합니다:
   ```bash
   cd ios
   pod install
   cd ..
   ```

3. 에뮬레이터 또는 실제 기기를 연결한 뒤, 앱을 실행합니다:
   ```bash
   flutter run
   ```

## 프로젝트 구조

- `lib/main.dart`: 앱의 진입점 및 테마 설정
- `lib/screens/home_screen.dart`: 메인 로직 및 UI가 위치한 화면 (사진 촬영, 텍스트 프리뷰, 배너 광고 등)
- `lib/screens/settings_screen.dart`: 설정 및 인앱 결제(광고 제거) 화면
- `lib/services/ocr_service.dart`: `google_ml_kit`을 사용한 텍스트 인식 로직 처리
- `lib/services/file_service.dart`: 텍스트를 파일로 저장하고 `share_plus`를 사용해 공유하는 로직
- `lib/utils/style.dart`: 앱 전반에서 사용하는 스타일(QuickOCRStyle) 정의

## 빌드 방법 (APK / iOS)

Android용 APK 빌드:
```bash
flutter build apk --release
```

iOS 빌드 (Xcode로 열어서 아카이브):
```bash
flutter build ios --release
```

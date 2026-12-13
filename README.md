# Flappy Bird — 통합 가이드 (6조 · 담당: 엄희성)

## 1. 폴더 복사

`lib/games/flappy_bird/` 폴더를 통합 프로젝트의 `lib/games/flappy_bird/`로 그대로 복사합니다.
(`lib/main.dart`는 개발용 런처라 가져가지 않습니다.)

```
lib/games/flappy_bird/
├── flappy_bird.dart   ← 이 파일만 import
└── src/               ← 내부 구현
```

## 2. 패키지 추가

통합 프로젝트 `pubspec.yaml`에 추가 후 `flutter pub get`:

```yaml
dependencies:
  shared_preferences: ^2.3.0
```

에셋(이미지·폰트·사운드)은 없으므로 `assets:` 설정은 필요 없습니다.

## 3. 게임 열기

```dart
import 'games/flappy_bird/flappy_bird.dart';

Navigator.of(context).push(
  MaterialPageRoute(builder: (_) => const FlappyBirdGame()),
);
```

게임 화면의 뒤로가기 버튼(시작·게임오버 화면에 표시)이나 기기 뒤로가기를 누르면 `Navigator.pop()`으로 이전 화면에 돌아갑니다.

Navigator를 쓰지 않는 구조라면 `onExit`로 나가기 동작을 지정합니다.

```dart
FlappyBirdGame(onExit: () => setState(() => currentGame = null))
```

`onExit`가 없고 돌아갈 화면도 없으면 뒤로가기 버튼은 숨겨집니다.

## 4. 주의사항

| 항목 | 내용 |
|---|---|
| 공개 API | `FlappyBirdGame` 위젯 하나뿐. `src/` 클래스는 내보내지 않아 다른 게임과 이름이 겹쳐도 충돌하지 않음 |
| 화면 방향 | 게임 진입 시 세로 고정, 나갈 때 고정 해제. 통합 앱이 방향을 고정해 쓴다면 복귀 후 다시 설정 필요 |
| 저장 키 | `shared_preferences`의 `flappy_bird.best_score`만 사용 |
| 화면 구성 | 자체 `Scaffold` 포함. `AppBar`로 감싸지 말고 전체 화면 라우트로 띄우기 |
| 상태바 | 게임에서 건드리지 않음 (통합 앱 설정을 따름) |
| 요구 버전 | Flutter 3.27 이상 (개발: Flutter 3.47.2 / Dart 3.13.2) |

## 5. 테스트 옮기기 (선택)

`test/game_world_test.dart`, `test/integration_flow_test.dart`를 통합 프로젝트 `test/`에 복사하고 import의 패키지 이름을 바꿉니다.

```dart
import 'package:flappy_bird/games/flappy_bird/src/game_world.dart';   // 변경 전
import 'package:<통합프로젝트이름>/games/flappy_bird/src/game_world.dart'; // 변경 후
```

`integration_flow_test.dart`의 첫 번째 테스트는 개발용 런처(`LauncherApp`)를 쓰므로 빼거나 통합 앱 목록 화면에 맞게 수정합니다.

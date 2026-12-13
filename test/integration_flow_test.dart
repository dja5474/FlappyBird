import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:flappy_bird/games/flappy_bird/flappy_bird.dart';
import 'package:flappy_bird/main.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  testWidgets('게임 목록에서 열고, 뒤로가기 버튼으로 목록에 돌아온다', (tester) async {
    await tester.pumpWidget(const LauncherApp());
    await tester.tap(find.text('Flappy Bird'));
    // 게임 화면은 매 프레임 애니메이션이 돌아서 pumpAndSettle 대신 시간만큼 진행
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.byType(FlappyBirdGame), findsOneWidget);
    expect(find.text('화면을 탭해서 시작'), findsWidgets); // 테두리+본문 두 겹으로 그려짐

    await tester.tap(find.byTooltip('게임 목록으로'));
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.byType(FlappyBirdGame), findsNothing);
    expect(find.text('게임 목록 (개발용 런처)'), findsOneWidget);
  });

  testWidgets('onExit을 넘기면 뒤로가기 시 그 콜백이 호출된다', (tester) async {
    var exited = false;
    await tester.pumpWidget(MaterialApp(home: FlappyBirdGame(onExit: () => exited = true)));
    await tester.pump(const Duration(milliseconds: 100));

    await tester.tap(find.byTooltip('게임 목록으로'));
    expect(exited, isTrue);
  });

  testWidgets('돌아갈 화면도 onExit도 없으면 뒤로가기 버튼을 숨긴다', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: FlappyBirdGame()));
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.byTooltip('게임 목록으로'), findsNothing);
  });
}

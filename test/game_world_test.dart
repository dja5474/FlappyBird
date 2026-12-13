import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:flappy_bird/games/flappy_bird/src/game_config.dart';
import 'package:flappy_bird/games/flappy_bird/src/game_world.dart';

void main() {
  const dt = 1 / 60;
  GameWorld newWorld() => GameWorld(width: 400, random: Random(1));

  test('첫 탭으로 게임이 시작되고 새가 위로 튄다', () {
    final w = newWorld();
    expect(w.phase, GamePhase.ready);
    w.tap();
    expect(w.phase, GamePhase.playing);
    expect(w.bird.velocity, GameConfig.flapVelocity);
  });

  test('아무것도 안 하면 바닥에 떨어져 게임오버', () {
    final w = newWorld()..tap();
    int? reported;
    w.onGameOver = (s) => reported = s;
    for (var i = 0; i < 300 && w.phase == GamePhase.playing; i++) {
      w.update(dt);
    }
    expect(w.phase, GamePhase.gameOver);
    expect(reported, 0);
  });

  test('통로 높이를 따라가면 기둥을 통과하며 점수가 오른다', () {
    final w = newWorld()..tap();
    for (var i = 0; i < 60 * 20; i++) {
      // 치트: 다음 기둥 통로 중앙에 새를 고정
      final next = w.pillars.where((p) => p.x + p.width > w.bird.x - w.bird.radius);
      if (next.isNotEmpty) {
        w.bird.y = next.first.gapCenterY;
        w.bird.velocity = 0;
      }
      w.update(dt);
    }
    expect(w.phase, GamePhase.playing);
    expect(w.score, greaterThan(5));
  });

  test('게임오버 직후엔 재시작 불가, 딜레이 후 탭하면 리셋', () {
    final w = newWorld()..tap();
    while (w.phase == GamePhase.playing) {
      w.update(dt);
    }
    w.tap();
    expect(w.phase, GamePhase.gameOver);
    for (var i = 0; i < 60; i++) {
      w.update(dt);
    }
    w.tap();
    expect(w.phase, GamePhase.ready);
    expect(w.score, 0);
    expect(w.pillars, isEmpty);
  });
}

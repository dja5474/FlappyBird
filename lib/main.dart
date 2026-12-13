import 'package:flutter/material.dart';

import 'games/flappy_bird/flappy_bird.dart';

/// 개발·테스트용 런처.
///
/// 조별 통합 앱의 "게임 목록 → 게임 선택" 흐름을 흉내 냅니다.
/// 통합할 때는 이 파일이 아니라 lib/games/flappy_bird/ 폴더만 가져가면 됩니다.
void main() => runApp(const LauncherApp());

class LauncherApp extends StatelessWidget {
  const LauncherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '6조 미니게임 (개발용)',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: const Color(0xFF3FA796)),
      home: const _GameListScreen(),
    );
  }
}

class _GameListScreen extends StatelessWidget {
  const _GameListScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('게임 목록 (개발용 런처)')),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.flutter_dash, size: 36),
            title: const Text('Flappy Bird'),
            subtitle: const Text('탭해서 기둥 사이를 통과하세요'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const FlappyBirdGame())),
          ),
          const ListTile(
            enabled: false,
            leading: Icon(Icons.videogame_asset_outlined, size: 36),
            title: Text('다른 팀원 게임'),
            subtitle: Text('통합 앱에서 이 자리에 추가됩니다'),
          ),
        ],
      ),
    );
  }
}

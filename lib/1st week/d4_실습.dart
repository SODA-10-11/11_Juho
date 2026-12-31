import 'package:flutter/material.dart';

// 앱의 시작점: Flutter가 가장 먼저 실행하는 함수
void main() {
  // routes 예제를 실행할 루트 위젯을 화면에 올린다.
  runApp(const RouteDemoApp());
}

// 화면 상태가 변하지 않는 앱 껍데기라서 StatelessWidget을 사용한다.
class RouteDemoApp extends StatelessWidget {
  // 위젯 트리를 다시 그릴 때 같은 위젯인지 구분하기 위해 key를 받는다.
  const RouteDemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    // 문서의 routes 스니펫을 실행 가능한 형태로 감싼 MaterialApp
    return MaterialApp(
      // 이름 있는 경로(라우트) 테이블: URL처럼 화면 이름을 등록한다.
      routes: <String, WidgetBuilder>{
        // 기본 화면 '/': HomeRouteScreen 위젯을 반환
        '/': (BuildContext context) => const HomeRouteScreen(),
        // 소개 화면 '/about': AboutRouteScreen 위젯을 반환
        '/about': (BuildContext context) => const AboutRouteScreen(),
      },
    );
  }
}

// '/' 경로에서 보여 줄 첫 번째 화면
class HomeRouteScreen extends StatelessWidget {
  const HomeRouteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home Route'),
      ),
      body: Center(
        child: ElevatedButton(
          // 버튼을 누르면 등록해 둔 '/about' 경로로 화면을 전환한다.
          onPressed: () => Navigator.pushNamed(context, '/about'),
          child: const Text('About으로 이동'),
        ),
      ),
    );
  }
}

// '/about' 경로에서 보여 줄 두 번째 화면
class AboutRouteScreen extends StatelessWidget {
  const AboutRouteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('About Route'),
      ),
      body: Center(
        child: ElevatedButton(
          // 현재 화면을 닫고 이전 화면('/')으로 돌아간다.
          onPressed: () => Navigator.pop(context),
          child: const Text('뒤로 가기'),
        ),
      ),
    );
  }
}

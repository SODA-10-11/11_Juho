// iOS(Cupertino) 스타일 위젯과 Widget/BuildContext를 쓰기 위해 필수
import 'package:flutter/cupertino.dart';

class MyApp extends StatelessWidget {
  // super.key를 넘겨서 위젯 트리에서 이 위젯을 구분할 수 있게 함
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // CupertinoApp은 iOS 앱의 루트(테마, 첫 화면 등)를 담당
    return const CupertinoApp(
      title: 'Flutter layout demo',
      theme: CupertinoThemeData(
        brightness: Brightness.light,
        primaryColor: CupertinoColors.systemBlue,
      ),
      // CupertinoPageScaffold는 child를 직접 받지 않고 body를 받음
      home: CupertinoPageScaffold(
        navigationBar: CupertinoNavigationBar(
          backgroundColor: CupertinoColors.systemGrey,
          middle: Text('Flutter layout demo'),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Hello World'),
            ],
          ),
        ),
      ),
    );
  }
}

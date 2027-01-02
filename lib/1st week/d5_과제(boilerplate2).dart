import 'package:flutter/material.dart';

// 앱의 시작점: Flutter가 가장 먼저 실행하는 함수
void main() {
  // routes 예제를 실행할 루트 위젯을 화면에 올린다.
  runApp(const SODAApp());
}

class SODAApp extends StatelessWidget {
  const SODAApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: '/soda',
      routes: <String, WidgetBuilder>{
        '/soda': (BuildContext context) {
          return const HomeScreen();
        },
      },
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
    State<HomeScreen> createState() => _HomeScreenState();
}
class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar( //앱 상단바
        centerTitle: false,
        backgroundColor: const Color(0xFF182949), //0xFF가 앞에 있고 그 뒤에 코드 넣기
        iconTheme: const IconThemeData(color: Color(0xFFFFFFFF)),
        title: const Text('SODA', style: TextStyle(color: Color(0xFFFFFFFF))),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none)),
          IconButton(onPressed: () {}, icon: const Icon(Icons.share)),
          IconButton(onPressed: () {}, icon: const Icon(Icons.search))
        ],
      ),
      body: Padding(padding:EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start, //TEXT BUTTON 왼쪽으로 붙이려고 썼는데 Card에는 영향 x ListTile이라서
        children: [
         Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: const BorderSide(color: Color(0xFFE0E0E0)),
          ),
          elevation: 0,
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            leading: const Icon(Icons.desktop_windows),
            title: const Text('This is List tile'),
            subtitle: const Text('List title 1'),
            onTap: (){},
          ),
         ),
         Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            leading: const Icon(Icons.desktop_windows),
            title: const Text('This is List tile'),
            subtitle: const Text('List title 2'),
            onTap: (){},
          ),
         ),
         Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            leading: const Icon(Icons.desktop_windows),
            title: const Text('This is List tile'),
            subtitle: const Text('List title 3'),
            onTap: (){},
          ),
         ),

         TextButton(
          style: TextButton.styleFrom(
            foregroundColor: const Color(0xff182949),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          onPressed: () {},
          child: Text(
            'TEXT BUTTON',
           ),
          ),

          const Spacer(), //밑으로 내려줌 공간 차지한다는 뜻
          IconButton.filled(
            style: IconButton.styleFrom(
              backgroundColor: const Color(0xff182949),
              foregroundColor: Colors.white,
            ),
            onPressed: (){},
            icon: const Icon(Icons.settings),
            selectedIcon: const Icon(Icons.settings),
          ),
          OutlinedButton(
            style: OutlinedButton.styleFrom(
              backgroundColor: const Color(0xFFFFE8E8),
              foregroundColor: const Color(0xff182949),
              side: BorderSide.none,
              shape: const StadiumBorder(),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
            ),
            onPressed: (){},
            child: Text('Outlined Button'),
          ),
        ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: const Color(0xff182949),
        foregroundColor: Colors.white,
        shape: const CircleBorder(),
        child: const Icon(Icons.add),
      ),

      bottomNavigationBar: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
          const Divider(
            height: 1,
            thickness: 1,
            color: Color(0xff212121),
          ),
          const SizedBox(
            height: 24,
          ),
          const Center(
            child: Text(
              'Copyright 2022 SODA All rights reserved.',
              style: TextStyle(fontSize: 14, color: Color(0xFF000000))
            ),
          ),
        ],
        ),
      ),

      drawer: Drawer( //설정 안하면 햄버거 자동으로 나옴
        backgroundColor: Colors.white,
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            DrawerHeader(
              decoration: const BoxDecoration(
                color: Color(0xFF182949),
              ),
              child: const Text('SODA',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20, color: Color(0xFFFFFFFF)), //항상 style속성 안에 넣어주기
              ),
            ),
            ListTile(
              leading: const Icon(Icons.favorite),
              title: const Text('Icon: favorite', style: TextStyle(color: Colors.grey),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

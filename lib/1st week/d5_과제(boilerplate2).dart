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
  int _currentIndex = 0;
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
      body: Center( //앱 화면 중간
        child: Text(
          'Copyright 2022 SODA  All rights reserved.',
          style: TextStyle(fontSize: 14, color: Colors.grey),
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
      bottomNavigationBar: BottomNavigationBar( //설정 따로 안하면 기본으로 선택시 purple색 나옴
        type: BottomNavigationBarType.fixed, //크기 고정
        backgroundColor: Colors.white,
        selectedItemColor: const Color(0xFF4B6EB1),
        unselectedItemColor: Colors.grey,
        currentIndex: _currentIndex,
        onTap: (int index){
          setState(() {
            _currentIndex = index;
          });
        },
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favorites',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.error),
            label: 'Information',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'Notification',
          ),
        ],
      ),
    );
  }
}

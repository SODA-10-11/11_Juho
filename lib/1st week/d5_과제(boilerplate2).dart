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
      body: Padding(padding:EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start, //TEXT BUTTON 왼쪽으로 붙이려고 썼는데 Card에는 영향 x ListTile이라서
        children: [
         Card(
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
            icon: const Icon(Icons.settings_outlined),
            selectedIcon: const Icon(Icons.settings),
          ),
          OutlinedButton(
            style: OutlinedButton.styleFrom(
              backgroundColor: const Color(0xFFFFE8E8),
              foregroundColor: const Color(0xff182949)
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

import 'package:flutter/material.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TextFieldDemo(),
    ),
  );
}

// 입력값에 따라 화면의 텍스트가 실시간으로 바뀌어야 하므로 StatefulWidget을 사용합니다.
class TextFieldDemo extends StatefulWidget {
  const TextFieldDemo({super.key});

  @override
  State<TextFieldDemo> createState() => _TextFieldDemoState();
}

class _TextFieldDemoState extends State<TextFieldDemo> {
  // 각 입력창의 글자를 읽어오거나 지우기 위한 리모컨(Controller)을 선언합니다.
  late TextEditingController _nicknameController;
  late TextEditingController _passwordController;

  // onChanged로 실시간 입력값을 받아 화면에 보여주기 위한 변수입니다.
  String _livePreview = '';

  @override
  void initState() {
    super.initState();
    // 화면이 처음 열릴 때 컨트롤러 두 개를 생성해 준비합니다.
    _nicknameController = TextEditingController();
    _passwordController = TextEditingController();
  }

  @override
  void dispose() {
    // 화면이 닫힐 때 컨트롤러가 메모리를 차지하지 않도록 정리합니다.
    _nicknameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('TextField 기능 테스트')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 1. 닉네임 입력창: 디자인 꾸미기 + 실시간 감지 + 전체 삭제 버튼
            TextField(
              controller: _nicknameController,
              maxLength: 10, // 최대 10글자까지만 입력 가능하도록 제한
              decoration: InputDecoration(
                border: const OutlineInputBorder(), // 사각형 테두리
                labelText: '닉네임',
                hintText: '예: 주호',
                prefixIcon: const Icon(Icons.person), // 앞쪽 사람 아이콘
                // 뒤쪽 X 버튼을 누르면 입력된 글자를 한 번에 지웁니다.
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    _nicknameController.clear();
                    setState(() {
                      _livePreview = '';
                    });
                  },
                ),
              ),
              // 한 글자씩 바뀔 때마다 화면을 다시 그려 실시간 미리보기를 갱신합니다.
              onChanged: (value) {
                setState(() {
                  _livePreview = value;
                });
              },
            ),

            const SizedBox(height: 16),

            // 2. 비밀번호 입력창: 숫자 키보드 + 글자 숨김(••••) 처리
            TextField(
              controller: _passwordController,
              obscureText: false, // 입력하는 글자를 점(•)으로 가려줍니다.
              keyboardType: TextInputType.number, // 숫자 전용 키보드를 띄웁니다.
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: '비밀번호 (숫자만 입력)',
                prefixIcon: Icon(Icons.lock),
              ),
            ),

            const SizedBox(height: 20),

            // onChanged 덕분에 입력하는 대로 실시간으로 바뀌는 텍스트
            Text(
              '실시간 입력 감지: $_livePreview',
              style: const TextStyle(fontSize: 16, color: Colors.blue),
            ),

            const SizedBox(height: 20),

            // 3. 버튼을 눌렀을 때 controller.text로 두 입력창의 최종 값을 꺼내옵니다.
            ElevatedButton(
              onPressed: () {
                final nickname = _nicknameController.text;
                final password = _passwordController.text;

                // 화면 하단에 잠깐 뜨는 알림바(SnackBar)로 입력 결과를 확인합니다.
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('입력 완료 -> 닉네임: $nickname / 비밀번호: $password'),
                  ),
                );
              },
              child: const Text('입력값 확인하기'),
            ),
          ],
        ),
      ),
    );
  }
}

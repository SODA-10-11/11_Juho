import 'package:flutter/material.dart';

void main() => runApp(const PohangGuideApp());

// 앱 전체의 테마와 첫 화면(Scaffold)을 잡는 루트 위젯
class PohangGuideApp extends StatelessWidget {
  const PohangGuideApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '포항 장소 가이드',
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('주말 나들이 가이드')),
        // 화면 세로 길이가 넘쳐도 위아래로 스크롤되도록 감싸는 위젯
        body: const SingleChildScrollView(
          child: Column(
            children: [
              BannerSection(),
              TitleSection(
                placeName: '영일대 해수욕장 & 해상누각',
                region: '경상북도 포항시 북구 두호동',
                rating: '4.8',
                visitorcount: '1,234',
              ),
              ButtonSection(),
              DescriptionSection(
                content:
                    '안녕하세요 불양티비입니다. 오늘은 포항 영일대 해수욕장과 해상누각을 소개해드리겠습니다.'
                    '동해안의 탁 트인 바다와 바다 위로 이어진 해상누각의 야경을 '
                    '함께 즐길 수 있는 포항의 대표 해변입니다. 해안 산책로를 따라 '
                    '카페 거리와 공원이 이어져 있어 가볍게 걷기 좋으며, 일출과 '
                    '밤바다 풍경 모두 감상하기 좋습니다.',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// 1. 상단 비주얼 배너 (이미지 파일 없이도 바로 테스트 가능)
class BannerSection extends StatelessWidget {
  const BannerSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity, // 가로를 화면 끝까지 꽉 채움
      height: 220,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF1565C0), Color(0xFF42A5F5)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.waves, size: 64, color: Colors.white),
          SizedBox(height: 12),
          Text(
            'YEONGILDAE BEACH',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}

/// 2. 제목 + 위치 + 별점 영역
class TitleSection extends StatelessWidget {
  const TitleSection({
    super.key,
    required this.placeName,
    required this.region,
    required this.rating,
    required this.visitorcount,
  });

  final String placeName;
  final String region;
  final String rating;
  final String visitorcount;

  @override
  Widget build(BuildContext context) {
    return Padding(
      // 네 방향 모두 24픽셀 안쪽 여백을 줌
      padding: const EdgeInsets.all(24),
      child: Row(
        children: [
          // Expanded: 오른쪽 별점 영역을 제외한 남은 가로 공간을 전부 차지하게 함
          Expanded(
            child: Column(
              // 세로 줄 안의 텍스트들을 왼쪽 기준으로 정렬
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Text(
                    placeName,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Text(
                  region,
                  style: TextStyle(color: Colors.grey[600], fontSize: 14),
                ),
              ],
            ),
          ),
          Icon(Icons.star, color: Colors.amber[700]),
          const SizedBox(width: 4), // 아이콘과 숫자 사이 4픽셀 간격
          Text(rating, style: const TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(width: 6),
          Text(
            '($visitorcount)',
            style: TextStyle(color: Colors.grey[600], fontSize: 13),
          ),
        ],
      ),
    );
  }
}

/// 3. 아이콘 + 라벨 버튼 3개 가로 배치 영역
class ButtonSection extends StatelessWidget {
  const ButtonSection({super.key});

  @override
  Widget build(BuildContext context) {
    const Color primaryColor = Color(0xFF1565C0);

    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        // 버튼 3개 사이의 간격을 화면 너비에 맞춰 균등 분배
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          ActionButtonItem(icon: Icons.call, label: '전화', color: primaryColor),
          ActionButtonItem(
            icon: Icons.near_me,
            label: '길찾기',
            color: primaryColor,
          ),
          ActionButtonItem(icon: Icons.share, label: '공유', color: primaryColor),
        ],
      ),
    );
  }
}

/// 버튼 1개를 담당하는 재사용 위젯 (위: 아이콘 / 아래: 글자)
class ActionButtonItem extends StatelessWidget {
  const ActionButtonItem({
    super.key,
    required this.icon,
    required this.label,
    required this.color,
  });

  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min, // 내용물 크기만큼만 세로 높이 차지
      children: [
        Icon(icon, color: color),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: color,
          ),
        ),
      ],
    );
  }
}

/// 4. 하단 설명 텍스트 영역
class DescriptionSection extends StatelessWidget {
  const DescriptionSection({super.key, required this.content});

  final String content;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Text(
        content,
        style: const TextStyle(
          fontSize: 15,
          height: 1.5, // 줄 간격(가독성용)
        ),
      ),
    );
  }
}

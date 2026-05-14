import 'package:flutter/material.dart';

void main() {
  runApp(const PeevoApp());
}

class PeevoApp extends StatelessWidget {
  const PeevoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0A0A0A),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF00C8E8),
          surface: Color(0xFF1C1C1E),
        ),
      ),
      home: const MainNavigation(),
    );
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const BoardScreen(),
    const ChatListScreen(),
    const MentorScreen(),
    const ShopScreen(),
    const MoreScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        type: BottomNavigationBarType.fixed,
        backgroundColor: const Color(0xFF141416),
        selectedItemColor: const Color(0xFF00C8E8),
        unselectedItemColor: const Color(0xFF3A3A3C),
        selectedFontSize: 10,
        unselectedFontSize: 10,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.grid_view_rounded), label: '게시판'),
          BottomNavigationBarItem(icon: Icon(Icons.chat_bubble_outline), label: '채팅방'),
          BottomNavigationBarItem(icon: Icon(Icons.sentiment_satisfied_alt_outlined), label: '멘토찾기'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart_outlined), label: '상점'),
          BottomNavigationBarItem(icon: Icon(Icons.more_horiz), label: '더보기'),
        ],
      ),
    );
  }
}

class BoardScreen extends StatelessWidget {
  const BoardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('게시판', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF141416),
        actions: [IconButton(icon: const Icon(Icons.search), onPressed: () {})],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          BoardCard(tag: '질문', title: '미적분 극한 개념 질문', info: '댓글 5개', point: '+5P'),
          BoardCard(tag: '공유', title: '영어 단어장 PDF 공유해요', info: '댓글 12개'),
          BoardCard(tag: '잡담', title: '오늘 공부 6시간 달성!', info: '댓글 3개'),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF00C8E8),
        child: const Icon(Icons.edit, color: Color(0xFF002D35)),
        onPressed: () {},
      ),
    );
  }
}

class ChatListScreen extends StatelessWidget {
  const ChatListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('채팅방', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF141416),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          ChatTile(title: '수학 스터디', subtitle: '멤버 4명', leadingText: '수'),
          ChatTile(title: '영어 회화방', subtitle: '멤버 7명', leadingText: '영'),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF00C8E8),
        child: const Icon(Icons.add, color: Color(0xFF002D35)),
        onPressed: () {},
      ),
    );
  }
}

class MentorScreen extends StatelessWidget {
  const MentorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('멘토 찾기', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF141416),
        actions: [IconButton(icon: const Icon(Icons.search), onPressed: () {})],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 40,
              backgroundColor: Colors.grey[800],
              child: const Icon(Icons.person, size: 50, color: Colors.white54),
            ),
            const SizedBox(height: 16),
            const Text('닉네임', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const Text('설명...', style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(icon: const Icon(Icons.favorite_border), onPressed: () {}),
                const SizedBox(width: 20),
                IconButton(icon: const Icon(Icons.person_add_alt_1), onPressed: () {}),
              ],
            )
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF00C8E8),
        child: const Icon(Icons.auto_awesome, color: Color(0xFF002D35)),
        onPressed: () {},
      ),
    );
  }
}

class ShopScreen extends StatelessWidget {
  const ShopScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('상점', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF141416),
        actions: [
          Center(
            child: Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Text('P 1,250P', style: TextStyle(color: Colors.orange[400], fontWeight: FontWeight.bold)),
            ),
          )
        ],
      ),
      body: Column(
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.all(12),
            child: Row(
              children: ['상품권', '문제집', '디자인', '기타'].map((cat) => Padding(
                padding: const EdgeInsets.only(right: 8),
                child: Chip(label: Text(cat), backgroundColor: const Color(0xFF2C2C2E)),
              )).toList(),
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: const [
                ShopItem(name: '문화상품권 5,000원', price: '5,000 P'),
                ShopItem(name: '문화상품권 10,000원', price: '10,000 P'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('더보기', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF141416),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: const Color(0xFF2C2C2E), borderRadius: BorderRadius.circular(12)),
            child: Row(
              children: [
                const CircleAvatar(backgroundColor: Color(0xFF1A3A40), child: Text('나', style: TextStyle(color: Color(0xFF00C8E8)))),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('열공학생', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    Text('P 1,250P 보유', style: TextStyle(color: Colors.orange[400], fontSize: 12)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _buildMenuTile('프로필 편집'),
          _buildMenuTile('알림 설정'),
          _buildMenuTile('앱 설정'),
        ],
      ),
    );
  }

  Widget _buildMenuTile(String title) {
    return Card(
      color: const Color(0xFF2C2C2E),
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        title: Text(title, style: const TextStyle(fontSize: 14)),
        trailing: const Icon(Icons.chevron_right, size: 20),
        onTap: () {},
      ),
    );
  }
}

class BoardCard extends StatelessWidget {
  final String tag, title, info;
  final String? point;
  const BoardCard({super.key, required this.tag, required this.title, required this.info, this.point});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: const Color(0xFF2C2C2E), borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(color: Colors.black26, borderRadius: BorderRadius.circular(4)),
                child: Text('<$tag>', style: const TextStyle(fontSize: 10, color: Colors.grey)),
              ),
              if (point != null) Text(point!, style: const TextStyle(color: Colors.orange, fontSize: 11, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 8),
          Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
          const SizedBox(height: 4),
          Text(info, style: const TextStyle(fontSize: 11, color: Colors.grey)),
        ],
      ),
    );
  }
}

class ChatTile extends StatelessWidget {
  final String title, subtitle, leadingText;
  const ChatTile({super.key, required this.title, required this.subtitle, required this.leadingText});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFF2C2C2E),
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: const Color(0xFF1A3A40),
          child: Text(leadingText, style: const TextStyle(color: Color(0xFF00C8E8))),
        ),
        title: Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle, style: const TextStyle(fontSize: 12)),
      ),
    );
  }
}

class ShopItem extends StatelessWidget {
  final String name, price;
  const ShopItem({super.key, required this.name, required this.price});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: const Color(0xFF2C2C2E), borderRadius: BorderRadius.circular(12)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(name, style: const TextStyle(fontSize: 14)),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(border: Border.all(color: Colors.orange), borderRadius: BorderRadius.circular(20)),
            child: Text(price, style: const TextStyle(color: Colors.orange, fontSize: 12, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }
}

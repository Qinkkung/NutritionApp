import 'package:flutter/material.dart';
import 'home.dart';
import 'favorites_screen.dart';
import 'chatbot_screen.dart';
import 'account_profile_screen.dart';

class MainLayout extends StatefulWidget {
  final String userName;
  MainLayout({required this.userName});

  @override
  _MainLayoutState createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _selectedIndex = 0;

  // รายการหน้าจอที่จะเปลี่ยนไปมา
  late List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = [
      HomeScreen(userName: widget.userName),
      FavoritesScreen(),
      Center(child: Text('Group Screen')), // 2: หน้า Group (ยังไม่ได้ทำ)
      ChatBotScreen(),
      AccountProfileScreen(),
    ];
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ไส้ในตรงกลางจอ (เนื้อหาจะเปลี่ยนไปตามปุ่มที่กด)
      body: _pages[_selectedIndex],

      // แถบเมนูด้านล่างจะอยู่ค้างตลอด
      bottomNavigationBar: Container(
        height: 70,
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 10,
              offset: Offset(0, -2),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildBottomNavItem(Icons.home, 'Home', 0),
            _buildBottomNavItem(Icons.favorite, 'Favorites', 1),
            _buildBottomNavItem(
              Icons.group_outlined,
              'Group',
              2,
              isCenter: true,
            ),
            _buildBottomNavItem(Icons.chat_bubble_outline, 'Chat Bot', 3),
            _buildBottomNavItem(Icons.person_outline, 'Account', 4),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomNavItem(
    IconData icon,
    String label,
    int index, {
    bool isCenter = false,
  }) {
    bool isSelected = _selectedIndex == index;

    return GestureDetector(
      onTap: () => _onItemTapped(index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: isCenter ? Color(0xFFFFD180) : Colors.transparent,
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: isSelected || isCenter ? Color(0xFFFF823A) : Colors.grey,
              size: 28,
            ),
          ),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              color: isSelected ? Color(0xFFFF823A) : Colors.grey,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

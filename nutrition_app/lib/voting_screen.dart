import 'package:flutter/material.dart';
import 'match_loading_screen.dart';

class VotingScreen extends StatefulWidget {
  const VotingScreen({Key? key}) : super(key: key);

  @override
  _VotingScreenState createState() => _VotingScreenState();
}

class _VotingScreenState extends State<VotingScreen> {
  // จำลองข้อมูลลิสต์ร้านอาหาร
  List<Map<String, dynamic>> restaurants = [
    {
      'id': '1',
      'name': 'ส้มตำแซ่บอีหลี',
      'type': 'อาหารไทย-อีสาน',
      'desc':
          'ร้านอาหารอีสานต้นตำรับ รสชาติจัดจ้าน เผ็ดร้อนถึงใจ เหมาะสำหรับคนชอบความแซ่บ',
      'distance': '2.5 กม.',
      'time': '15 นาที',
      'score': 'สุขภาพ 2.5',
      'menu': 'ส้มตำไทยคอหมูย่าง',
      'image':
          'https://images.unsplash.com/photo-1564834724105-918b73d1b9e0?q=80&w=600&auto=format&fit=crop',
      'isStarred': false,
    },
    {
      'id': '2',
      'name': 'คาเฟ่คลีนสายชิล',
      'type': 'คาเฟ่-อาหารสุขภาพ',
      'desc':
          'บรรยากาศดี นั่งทำงานได้ยาวๆ อาหารแคลอรี่ต่ำ เครื่องดื่มไม่มีน้ำตาล',
      'distance': '1.2 กม.',
      'time': '5 นาที',
      'score': 'สุขภาพ 4.8',
      'menu': 'สลัดแซลมอนอโวคาโด',
      'image':
          'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?q=80&w=600&auto=format&fit=crop',
      'isStarred': true,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Vote',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black87,
            fontSize: 20,
          ),
        ),
        backgroundColor: const Color(0xFFF8F9FA),
        elevation: 0,
      ),
      body: restaurants.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'โหวตครบทุกร้านแล้ว! 🎉',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () {
                      // เมื่อโหวตครบ ให้เปลี่ยนไปหน้าจอโหลดผลลัพธ์
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const MatchLoadingScreen(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF6B66D8),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 32,
                        vertical: 16,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      elevation: 0,
                    ),
                    child: const Text(
                      'ดูผลการโหวต',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            )
          : Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              child: Stack(
                children: restaurants.reversed.map((restaurant) {
                  bool isTopCard = restaurant['id'] == restaurants.first['id'];

                  return isTopCard
                      ? Dismissible(
                          key: Key(restaurant['id']),
                          onDismissed: (direction) {
                            setState(() {
                              restaurants.removeAt(0);
                            });
                          },
                          child: _buildCard(restaurant),
                        )
                      : _buildCard(restaurant);
                }).toList(),
              ),
            ),
    );
  }

  Widget _buildCard(Map<String, dynamic> data) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 15,
            spreadRadius: 2,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Column(
          children: [
            // ส่วนรูปภาพด้านบน
            Expanded(
              flex: 5,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(data['image'], fit: BoxFit.cover),
                  // ปุ่มดาว (Favorite) ย้ายมามุมซ้ายบน
                  Positioned(
                    top: 16,
                    left: 16,
                    child: _buildSmallIconButton(
                      data['isStarred'] ? Icons.star : Icons.star_border,
                      iconColor: data['isStarred']
                          ? const Color(0xFF6B66D8)
                          : Colors.black87,
                      onTap: () {
                        setState(() {
                          data['isStarred'] = !data['isStarred'];
                        });
                      },
                    ),
                  ),
                  // ปุ่มวงกลมขวาบน (Info, Share)
                  Positioned(
                    top: 16,
                    right: 16,
                    child: Column(
                      children: [
                        _buildSmallIconButton(Icons.info_outline, onTap: () {}),
                        const SizedBox(height: 12),
                        _buildSmallIconButton(
                          Icons.near_me_outlined,
                          onTap: () {},
                        ),
                      ],
                    ),
                  ),
                  // แสดงโปรไฟล์เพื่อนที่โหวตร้านนี้
                  Positioned(
                    bottom: 40,
                    left: 0,
                    right: 0,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _buildVoterAvatar('assets/robot.png', 0),
                        _buildVoterAvatar('assets/robot.png', -10),
                        _buildVoterAvatar('assets/robot.png', -20),
                      ],
                    ),
                  ),
                  // แก๊งปุ่ม Action ด้านล่าง (เหลือแค่ กากบาท และ หัวใจ)
                  Positioned(
                    bottom: -30,
                    left: 0,
                    right: 0,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _buildActionButton(
                          Icons.close,
                          const Color(0xFFF05454),
                          () {
                            _swipeCard();
                          },
                        ),
                        const SizedBox(width: 24),
                        _buildActionButton(
                          Icons.favorite,
                          const Color(0xFF17C3B2),
                          () {
                            _swipeCard();
                          },
                          size: 70,
                          iconSize: 35,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            // ส่วนรายละเอียดด้านล่าง
            Expanded(
              flex: 4,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 40, 20, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          data['name'],
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF2F4FF),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            data['score'],
                            style: const TextStyle(
                              color: Color(0xFF6B66D8),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      data['type'],
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade600,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      data['desc'],
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.black87,
                        height: 1.4,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Icon(
                          Icons.location_on_outlined,
                          size: 16,
                          color: Colors.grey.shade600,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          data['distance'],
                          style: TextStyle(color: Colors.grey.shade600),
                        ),
                        const SizedBox(width: 16),
                        Icon(
                          Icons.access_time,
                          size: 16,
                          color: Colors.grey.shade600,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          data['time'],
                          style: TextStyle(color: Colors.grey.shade600),
                        ),
                      ],
                    ),
                    const Spacer(),
                    Row(
                      children: [
                        const Text(
                          'เมนูแนะนำ:',
                          style: TextStyle(
                            color: Color(0xFF6B66D8),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            data['menu'],
                            style: const TextStyle(fontWeight: FontWeight.bold),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVoterAvatar(String imagePath, double marginLeft) {
    return Transform.translate(
      offset: Offset(marginLeft, 0),
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white, width: 2),
          image: DecorationImage(
            image: AssetImage(imagePath),
            fit: BoxFit.cover,
          ),
          color: Colors.grey.shade200,
        ),
      ),
    );
  }

  // อัปเดตฟังก์ชันนี้ให้รองรับการกดและเปลี่ยนสีได้
  Widget _buildSmallIconButton(
    IconData icon, {
    Color iconColor = Colors.black87,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.9),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: iconColor, size: 20),
      ),
    );
  }

  Widget _buildActionButton(
    IconData icon,
    Color color,
    VoidCallback onTap, {
    double size = 56,
    double iconSize = 28,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.4),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Icon(icon, color: Colors.white, size: iconSize),
      ),
    );
  }

  void _swipeCard() {
    if (restaurants.isNotEmpty) {
      setState(() {
        restaurants.removeAt(0);
      });
    }
  }
}

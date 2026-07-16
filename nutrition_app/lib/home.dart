import 'package:flutter/material.dart';
import 'restaurant_detail.dart';
import 'search_screen.dart';

class HomeScreen extends StatefulWidget {
  final String
  userName; // คงตัวแปรนี้ไว้เพื่อรับค่าจากหน้า Login หรือ AI Intro จะได้ไม่ Error

  HomeScreen({required this.userName});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // ข้อมูลจำลองสำหรับร้านอาหาร
  final List<Map<String, String>> restaurants = [
    {
      'name': 'ร้านอร่อยเพื่อสุขภาพ',
      'type': 'อาหารไทย & คลีน',
      'rating': '4.8',
      'image':
          'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=500&q=80',
    },
    {
      'name': 'The Green Bowl Cafe',
      'type': 'มังสวิรัติ & วีแกน',
      'rating': '4.5',
      'image':
          'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=500&q=80',
    },
    {
      'name': 'สลัดคุณยาย',
      'type': 'สลัด & เครื่องดื่ม',
      'rating': '4.9',
      'image':
          'https://images.unsplash.com/photo-1490645935967-10de6ba17061?w=500&q=80',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // ---------------------------------------------------------
            // 1. ส่วนหัว (Header) โลโก้ + ช่องค้นหา (ลบคำทักทายออกแล้ว)
            // ---------------------------------------------------------
            Container(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              decoration: BoxDecoration(
                color: Color(0xFFFFD180), // พื้นหลังสีส้มอ่อน
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                ),
              ),
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start, // จัดโลโก้ให้ชิดซ้าย
                children: [
                  // โลโก้แอป
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color(0xFFFF823A),
                      image: DecorationImage(
                        image: AssetImage('assets/Logo.png'),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  SizedBox(height: 15),
                  // ช่องค้นหา
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 15),
                    height: 45,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.search, color: Colors.grey),
                        SizedBox(width: 10),
                        Expanded(
                          child: TextField(
                            readOnly: true,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => SearchScreen(),
                                ),
                              );
                            },
                            decoration: InputDecoration(
                              hintText: 'ค้นหาร้านอาหารหรือเมนูสุขภาพ',
                              hintStyle: TextStyle(
                                color: Colors.grey,
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                              ),
                              border: InputBorder.none,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // พื้นที่หลักที่เลื่อนได้
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ---------------------------------------------------------
                    // 2. หมวดหมู่ (Categories)
                    // ---------------------------------------------------------
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildCategoryIcon(
                          Icons.rice_bowl,
                          'Rice',
                          Color(0xFFE1BEE7),
                        ),
                        _buildCategoryIcon(
                          Icons.eco,
                          'Healthy',
                          Color(0xFFC8E6C9),
                        ),
                        _buildCategoryIcon(
                          Icons.local_cafe,
                          'Drink',
                          Color(0xFFB3E5FC),
                        ),
                      ],
                    ),
                    SizedBox(height: 15),
                    Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        'View all',
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    SizedBox(height: 10),

                    // ---------------------------------------------------------
                    // 3. รายการร้านอาหาร
                    // ---------------------------------------------------------
                    ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: restaurants.length,
                      itemBuilder: (context, index) {
                        final restaurant = restaurants[index];
                        return _buildRestaurantCard(restaurant, context);
                      },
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

  // ฟังก์ชันสร้างไอคอนหมวดหมู่
  Widget _buildCategoryIcon(IconData icon, String title, Color bgColor) {
    return Column(
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: bgColor,
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white, width: 2),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 4,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Icon(icon, size: 30, color: Colors.black87),
        ),
        SizedBox(height: 8),
        Text(
          title,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey.shade700,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  // ฟังก์ชันสร้างการ์ดร้านอาหาร (เพิ่มปุ่มกดไปหน้ารายละเอียด)
  Widget _buildRestaurantCard(
    Map<String, String> restaurant,
    BuildContext context,
  ) {
    return GestureDetector(
      onTap: () {
        // เมื่อผู้ใช้กดที่รูปภาพร้านอาหาร จะเด้งไปหน้ารายละเอียดร้านทันที
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                RestaurantDetailScreen(restaurant: restaurant),
          ),
        );
      },
      child: Container(
        margin: EdgeInsets.only(bottom: 15),
        height: 200,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 5,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ส่วนรูปภาพ
            Expanded(
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(15),
                      topRight: Radius.circular(15),
                    ),
                    child: Image.network(
                      restaurant['image']!,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  // ไล่สีดำให้ตัวหนังสือมองเห็นชัดขึ้น
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(15),
                        topRight: Radius.circular(15),
                      ),
                      gradient: LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                        colors: [
                          Colors.black.withOpacity(0.7),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                  // ชื่อร้านและเรตติ้งที่ซ้อนบนรูป
                  Positioned(
                    bottom: 10,
                    left: 15,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.star, color: Colors.amber, size: 16),
                            SizedBox(width: 4),
                            Text(
                              restaurant['rating']!,
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        Text(
                          restaurant['name']!,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            // ส่วนข้อความด้านล่างรูป (ประเภทร้าน)
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Text(
                restaurant['type']!,
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

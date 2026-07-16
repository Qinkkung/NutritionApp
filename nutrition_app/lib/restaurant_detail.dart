import 'package:flutter/material.dart';
import 'menu_detail.dart'; // 👈 อย่าลืม Import หน้ารายละเอียดเมนู

class RestaurantDetailScreen extends StatefulWidget {
  // รับข้อมูลร้านอาหารมาจากหน้า Home
  final Map<String, String>? restaurant;

  // ใส่ {} หมายถึงเป็น Optional สามารถเรียกแบบไม่ส่งอะไรมาก็ได้ (ป้องกัน Error เดิม)
  RestaurantDetailScreen({this.restaurant});

  @override
  _RestaurantDetailScreenState createState() => _RestaurantDetailScreenState();
}

class _RestaurantDetailScreenState extends State<RestaurantDetailScreen> {
  int _selectedIndex = 0;

  // ข้อมูลจำลองเมนูอาหาร
  final List<Map<String, dynamic>> menuItems = [
    {
      'name': 'ไก่ทอด',
      'rating': '4.5',
      'reviews': '20',
      'price': '45',
      'image':
          'https://images.unsplash.com/photo-1626082927389-6cd097cdc6ec?w=500&q=80',
    },
    {
      'name': 'สลัดไก่',
      'rating': '4.5',
      'reviews': '99',
      'price': '60',
      'image':
          'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=500&q=80',
    },
    {
      'name': 'ไก่สไปซี่',
      'rating': '4.5',
      'reviews': '20',
      'price': '45',
      'image':
          'https://images.unsplash.com/photo-1604908176997-125f25cc6f3d?w=500&q=80',
    },
    {
      'name': 'เฟรนฟราย',
      'rating': '4.5',
      'reviews': '20',
      'price': '45',
      'image':
          'https://images.unsplash.com/photo-1576107232684-1279f390859f?w=500&q=80',
    },
  ];

  @override
  Widget build(BuildContext context) {
    // กำหนดค่าเริ่มต้น หากไม่ได้ส่งข้อมูลร้านมา
    final String restaurantName =
        widget.restaurant?['name'] ?? 'ร้านอร่อยเพื่อสุขภาพ';
    final String restaurantImage =
        widget.restaurant?['image'] ??
        'https://images.unsplash.com/photo-1555396273-367ea4eb4db5?w=800&q=80';
    final String restaurantRating = widget.restaurant?['rating'] ?? '4.8';

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ---------------------------------------------------------
            // 1. ส่วนรูปหน้าปกและกล่องข้อมูลร้าน (Stack)
            // ---------------------------------------------------------
            Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.topCenter,
              children: [
                Container(
                  height: 250,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: NetworkImage(restaurantImage),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                Positioned(
                  top: 50,
                  left: 20,
                  child: GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      padding: EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.arrow_back,
                        color: Colors.black87,
                        size: 20,
                      ),
                    ),
                  ),
                ),

                Container(margin: EdgeInsets.only(top: 200), height: 100),

                Positioned(
                  top: 180,
                  left: 20,
                  right: 20,
                  child: Container(
                    padding: EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 15,
                          offset: Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _buildTag(
                              'Deal \$1',
                              Color(0xFFE0F2F1),
                              Color(0xFF00897B),
                            ),
                            SizedBox(width: 10),
                            _buildTag(
                              'Near you',
                              Color(0xFFEDE7F6),
                              Color(0xFF5E35B1),
                            ),
                          ],
                        ),
                        SizedBox(height: 15),

                        Text(
                          restaurantName,
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        SizedBox(height: 20),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _buildInfoIcon(Icons.access_time, '6am - 9pm'),
                            _buildInfoIcon(Icons.location_on_outlined, '2 km'),
                            _buildInfoIcon(
                              Icons.local_offer_outlined,
                              '\$5 - \$50',
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ---------------------------------------------------------
                  // 2. แถบคะแนนรีวิว
                  // ---------------------------------------------------------
                  SizedBox(height: 10),
                  InkWell(
                    onTap: () {},
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 15.0),
                      child: Row(
                        children: [
                          Icon(
                            Icons.star_border,
                            color: Colors.amber,
                            size: 24,
                          ),
                          SizedBox(width: 10),
                          Text(
                            '$restaurantRating (289 reviews)',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: Colors.black87,
                            ),
                          ),
                          Spacer(),
                          Icon(Icons.chevron_right, color: Colors.grey),
                        ],
                      ),
                    ),
                  ),
                  Divider(color: Colors.grey.shade200, thickness: 1),
                  SizedBox(height: 20),

                  // ---------------------------------------------------------
                  // 3. หมวดหมู่เมนู (For you)
                  // ---------------------------------------------------------
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'For you',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      Text(
                        'View all',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Colors.grey.shade500,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 15),

                  // ตารางเมนูอาหาร (GridView) ส่ง context เข้าไปใน _buildMenuItemCard ด้วย
                  GridView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 15,
                      mainAxisSpacing: 15,
                      childAspectRatio: 0.85,
                    ),
                    itemCount: menuItems.length,
                    itemBuilder: (context, index) {
                      final item = menuItems[index];
                      // 👈 ตรงนี้แหละที่ส่งต่อ Context
                      return _buildMenuItemCard(item, context);
                    },
                  ),
                  SizedBox(height: 30),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- Widget ย่อย ---

  Widget _buildTag(String text, Color bgColor, Color textColor) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: textColor,
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildInfoIcon(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 16, color: Colors.grey.shade500),
        SizedBox(width: 4),
        Text(
          text,
          style: TextStyle(
            fontSize: 13,
            color: Colors.grey.shade700,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  // 👈 ส่วนที่แก้แล้ว มี GestureDetector ล้อมรอบ และรับ parameter context
  Widget _buildMenuItemCard(Map<String, dynamic> item, BuildContext context) {
    return GestureDetector(
      onTap: () {
        // เมื่อกดที่การ์ดเมนู ให้เด้งไปหน้ารายละเอียดเมนู (MenuDetailScreen)
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => MenuDetailScreen(menuItem: item),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 8,
              offset: Offset(0, 2),
            ),
          ],
          border: Border.all(color: Colors.grey.shade100),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                child: Image.network(
                  item['image'],
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item['name'],
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Colors.black87,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.star, color: Colors.amber, size: 14),
                          SizedBox(width: 2),
                          Text(
                            '${item['rating']} ',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                          Text(
                            '(${item['reviews']})',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey.shade500,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        item['price'],
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

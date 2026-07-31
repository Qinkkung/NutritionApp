import 'package:flutter/material.dart';
import 'group_details_screen.dart';

class MatchFoundScreen extends StatelessWidget {
  const MatchFoundScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // 1. รูปภาพพื้นหลัง
          Image.network(
            'https://images.unsplash.com/photo-1564834724105-918b73d1b9e0?q=80&w=800&auto=format&fit=crop', // รูปส้มตำ
            fit: BoxFit.cover,
          ),

          // เลเยอร์ทำสีเข้มด้านล่างให้ตัวหนังสือชัดขึ้น
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.transparent, Colors.black.withOpacity(0.8)],
              ),
            ),
          ),

          // 2. ข้อความ Match found ตรงกลาง
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Match found!',
                style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  shadows: [
                    Shadow(
                      color: Colors.black45,
                      blurRadius: 10,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'ทุกคนเจอร้านที่ใช่!',
                style: TextStyle(fontSize: 18, color: Colors.white),
              ),
              const SizedBox(height: 24),
              // ไอคอนหัวใจตรงกลาง
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(
                    0xFFFACC15,
                  ).withOpacity(0.9), // สีเหลืองทอง
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFFACC15).withOpacity(0.5),
                      blurRadius: 20,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.favorite,
                  color: Colors.white,
                  size: 40,
                ),
              ),
            ],
          ),

          // ปุ่มกากบาทขวาบน
          Positioned(
            top: 50,
            right: 20,
            child: InkWell(
              onTap: () => Navigator.pop(context),
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.close, color: Colors.black87),
              ),
            ),
          ),

          // 3. ข้อมูลร้านอาหารและปุ่มด้านล่าง
          Positioned(
            bottom: 30,
            left: 20,
            right: 20,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'ส้มตำแซ่บอีหลี',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'อาหารไทย - อีสาน',
                  style: TextStyle(fontSize: 16, color: Colors.white70),
                ),
                const SizedBox(height: 8),
                const Text(
                  'ร้านอาหารอีสานต้นตำรับ รสชาติจัดจ้าน เผ็ดร้อนถึงใจ เหมาะสำหรับคนชอบความแซ่บ',
                  style: TextStyle(fontSize: 14, color: Colors.white),
                  maxLines: 2,
                ),
                const SizedBox(height: 24),

                // สองปุ่ม: รายละเอียด และ นำทาง
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          // ไปหน้ารายละเอียดกลุ่ม
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const GroupDetailsScreen(),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        child: const Text(
                          'รายละเอียด',
                          style: TextStyle(
                            color: Colors.black87,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          // TODO: ใส่ url_launcher เพื่อเปิด Google Maps
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(
                            0xFFFACC15,
                          ), // สีเหลืองทอง
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        child: const Text(
                          'นำทาง',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

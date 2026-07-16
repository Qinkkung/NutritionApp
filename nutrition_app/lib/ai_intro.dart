import 'package:flutter/material.dart';
import 'main_layout.dart';

class AiIntroScreen extends StatelessWidget {
  final String userName;

  AiIntroScreen({this.userName = 'กัญญาวีร์'});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        // เพิ่ม SingleChildScrollView เพื่อป้องกันปัญหาจอเล็กแล้วหน้าล้น
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 15.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // 1. โลโก้มุมซ้ายบน (เล็กลงนิดนึง)
              Align(
                alignment: Alignment.topLeft,
                child: Container(
                  width: 40, // ลดจาก 45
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
              ),
              SizedBox(height: 25), // ระยะห่างจากโลโก้ลงมาหุ่นยนต์
              // 2. รูปหุ่นยนต์ AI (ลดขนาดลง)
              Stack(
                alignment: Alignment.bottomCenter,
                children: [
                  Container(
                    margin: EdgeInsets.only(bottom: 12),
                    width: 110,
                    height: 110,
                    decoration: BoxDecoration(
                      color: Color.fromARGB(253, 249, 170, 86),
                      shape: BoxShape.circle,
                      image: DecorationImage(
                        image: AssetImage('assets/robot.png'),
                        fit: BoxFit.cover, // สั่งให้รูปขยายเต็มวงกลมพอดี
                      ),
                    ),
                  ),
                  // ป้าย "พร้อมใช้งาน"
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                    decoration: BoxDecoration(
                      color: Color(0xFFF06292),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      'พร้อมใช้งาน',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 25), // เพิ่มระยะห่าง
              // 3. ข้อความทักทาย (ฟอนต์เล็กลง และเพิ่มระยะห่างบรรทัด height: 1.4)
              Text(
                'สวัสดี ! คุณ$userName\nฉันคือนักโภชนาการส่วนตัวของคุณ',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18, // ลดจาก 20
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                  height: 1.4, // เพิ่มระยะห่างระหว่างบรรทัด
                ),
              ),
              SizedBox(height: 30),

              // 4. รายการความสามารถของ AI
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40.0),
                child: Column(
                  children: [
                    _buildFeatureItem('วิเคราะห์โปรไฟล์'),
                    SizedBox(height: 10), // เพิ่มระยะห่างระหว่างแต่ละข้อ
                    _buildFeatureItem('แนะนำเมนู'),
                    SizedBox(height: 10),
                    _buildFeatureItem('ให้คำปรึกษาการสั่งอาหาร'),
                  ],
                ),
              ),

              SizedBox(
                height: 45,
              ), // ใช้ SizedBox แทน Spacer() จะปลอดภัยกว่าบนจอเล็ก
              // 5. ข้อความก่อนปุ่ม
              Text(
                'ฉันพร้อมแล้วที่จะให้คำแนะนำคุณ เริ่มกันเลย!',
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.black87,
                  fontWeight: FontWeight.w500,
                ), // ลดจาก 14
              ),
              SizedBox(height: 15),

              // 6. ปุ่ม "เริ่มกันเลย"
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (context) => MainLayout(userName: userName),
                      ),
                      (Route<dynamic> route) => false,
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF6B4EFF),
                    padding: EdgeInsets.symmetric(
                      vertical: 14,
                    ), // ทำให้ปุ่มบางลงนิดนึง
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: Text(
                    'เริ่มกันเลย',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ), // ลดจาก 18
                ),
              ),
              SizedBox(height: 15),

              // 7. ข้อความ Privacy Policy
              Text(
                'ความเป็นส่วนตัวของคุณคือสิ่งสำคัญ\nเราจะใช้ข้อมูลตามความยินยอมของคุณเท่านั้น',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 10,
                  color: Colors.grey.shade500,
                  height: 1.3,
                ),
              ),
              SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }

  // ฟังก์ชันสร้างแถวรายการ
  Widget _buildFeatureItem(String text) {
    return Row(
      children: [
        Icon(
          Icons.check_circle_outline,
          color: Color(0xFF6B4EFF),
          size: 20,
        ), // ไอคอนติ๊กถูกเล็กลง
        SizedBox(width: 12), // ระยะห่างระหว่างไอคอนกับตัวหนังสือ
        Text(
          text,
          style: TextStyle(fontSize: 14, color: Colors.black87),
        ), // ฟอนต์เล็กลง
      ],
    );
  }
}

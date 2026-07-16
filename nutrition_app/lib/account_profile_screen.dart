import 'package:flutter/material.dart';
import 'edit_profile_screen.dart';

class AccountProfileScreen extends StatefulWidget {
  @override
  _AccountProfileScreenState createState() => _AccountProfileScreenState();
}

class _AccountProfileScreenState extends State<AccountProfileScreen> {
  // ข้อมูลจำลอง (Mock Data) ที่ตอนนี้สามารถเปลี่ยนแปลงได้แล้ว
  Map<String, dynamic> userData = {
    'name': 'กัญญาวีย์ ศรีพันธ์',
    'email': 'kanyawee.s@example.com',
    'isPremium': true,
    'weight': '60',
    'height': '160',
    'age': '21',
    'bmr': '1,450',
    'tdee': '2,000',
    'bloodType': 'O',
    'medicalConditions': ['ความดันโลหิตสูง', 'โรคภูมิแพ้เกสรดอกไม้'],
    'allergies': ['กุ้ง', 'ถั่วลิสง'],
    'preferences': ['มังสวิรัติ', 'ปราศจากกลูเตน'],
  };

  // ฟังก์ชันสำหรับเปิดหน้าแก้ไข และรอรับข้อมูลที่ส่งกลับมาอัปเดต
  Future<void> _navigateToEditProfile() async {
    final updatedData = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => EditProfileScreen(currentData: userData),
      ),
    );

    // ถ้ามีการส่งข้อมูลใหม่กลับมา ให้ทำการอัปเดตหน้าจอ
    if (updatedData != null) {
      setState(() {
        userData = updatedData;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'บัญชีของฉัน',
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.w600,
            fontSize: 18,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Column(
          children: [
            Center(
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 45,
                    backgroundImage: NetworkImage(
                      'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=500&q=80',
                    ),
                    backgroundColor: Colors.grey.shade200,
                  ),
                  SizedBox(height: 15),
                  Text(
                    userData['name'],
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    userData['email'],
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: Colors.grey.shade600,
                    ), // ใช้ Regular
                  ),
                  SizedBox(height: 10),
                  if (userData['isPremium'])
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Color(0xFFF06292),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        'พรีเมียม',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed:
                          _navigateToEditProfile, // 👈 เรียกใช้ฟังก์ชันเปิดหน้าแก้ไข
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF6B4EFF),
                        padding: EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        elevation: 0,
                      ),
                      child: Text(
                        'แก้ไขโปรไฟล์',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 30),

            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'สรุปสุขภาพ',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
            ),
            SizedBox(height: 15),
            GridView.count(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              childAspectRatio: 2.5,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              children: [
                _buildSummaryItem(
                  Icons.scale_outlined,
                  'น้ำหนัก',
                  '${userData['weight']} กก.',
                ),
                _buildSummaryItem(
                  Icons.height_outlined,
                  'ส่วนสูง',
                  '${userData['height']} ซม.',
                ),
                _buildSummaryItem(
                  Icons.calendar_today_outlined,
                  'อายุ',
                  '${userData['age']} ปี',
                ),
                _buildSummaryItem(
                  Icons.monitor_heart_outlined,
                  'BMR',
                  '${userData['bmr']} (สุขภาพดี)',
                ),
                _buildSummaryItem(
                  Icons.assignment_ind_outlined,
                  'TDEE',
                  '${userData['tdee']} kcal/วัน',
                ),
                _buildSummaryItem(
                  Icons.water_drop_outlined,
                  'กรุ๊ปเลือด',
                  userData['bloodType'],
                ),
              ],
            ),
            SizedBox(height: 15),
            Center(
              child: TextButton(
                onPressed:
                    _navigateToEditProfile, // 👈 กดแล้วไปหน้าแก้ไขเหมือนกัน
                child: Text(
                  'จัดการข้อมูลสุขภาพ',
                  style: TextStyle(
                    color: Color(0xFF6B4EFF),
                    fontWeight: FontWeight.w400,
                  ),
                ), // ใช้ Regular
              ),
            ),
            Divider(color: Colors.grey.shade200, height: 30, thickness: 1),

            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'เงื่อนไขทางการแพทย์และอาหาร',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
            ),
            SizedBox(height: 15),

            _buildConditionSection(
              Icons.medical_services_outlined,
              'เงื่อนไขทางการแพทย์',
              userData['medicalConditions'],
              Color(0xFF6B4EFF),
            ),
            SizedBox(height: 15),
            _buildConditionSection(
              Icons.error_outline,
              'อาหารที่แพ้',
              userData['allergies'],
              Color(0xFFE53935),
            ),
            SizedBox(height: 15),
            _buildConditionSection(
              Icons.person_outline,
              'ความชอบด้านอาหาร',
              userData['preferences'],
              Color(0xFF6B4EFF),
            ),

            SizedBox(height: 15),
            Center(
              child: TextButton(
                onPressed:
                    _navigateToEditProfile, // 👈 กดแล้วไปหน้าแก้ไขเหมือนกัน
                child: Text(
                  'จัดการเงื่อนไขและอาหาร',
                  style: TextStyle(
                    color: Color(0xFF6B4EFF),
                    fontWeight: FontWeight.w400,
                  ),
                ), // ใช้ Regular
              ),
            ),
            SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF6B4EFF),
                  padding: EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  elevation: 0,
                ),
                child: Text(
                  'ออกจากระบบ',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
            SizedBox(height: 15),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFFE53935),
                  padding: EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  elevation: 0,
                ),
                child: Text(
                  'ลบบัญชี',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
            SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryItem(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, color: Colors.grey.shade600, size: 24),
        SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: Colors.grey.shade600,
                ),
              ), // Regular
              SizedBox(height: 2),
              Text(
                value,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.black87,
                  fontWeight: FontWeight.w500,
                ), // Medium
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildConditionSection(
    IconData titleIcon,
    String title,
    List<dynamic> items,
    Color iconColor,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(titleIcon, color: iconColor, size: 20),
            SizedBox(width: 8),
            Text(
              title,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.black87,
              ),
            ), // Medium
          ],
        ),
        SizedBox(height: 8),
        ...items
            .map(
              (item) => Padding(
                padding: const EdgeInsets.only(left: 28, bottom: 6),
                child: Row(
                  children: [
                    Icon(
                      titleIcon == Icons.error_outline
                          ? Icons.face_retouching_off
                          : Icons.favorite_border,
                      color: iconColor,
                      size: 14,
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        item,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: Colors.black87,
                        ),
                      ),
                    ), // Regular
                  ],
                ),
              ),
            )
            .toList(),
      ],
    );
  }
}

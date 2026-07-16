import 'package:flutter/material.dart';

class MenuDetailScreen extends StatefulWidget {
  final Map<String, dynamic> menuItem;

  MenuDetailScreen({required this.menuItem});

  @override
  _MenuDetailScreenState createState() => _MenuDetailScreenState();
}

class _MenuDetailScreenState extends State<MenuDetailScreen> {
  bool _isLoadingAI = true;

  // ข้อมูลจำลองตามเรฟเฟอเรนซ์
  final String menuName = 'สลัดไก่ย่างเมดิเตอร์เรเนียน';
  final List<String> ingredients = [
    'อกไก่ย่าง',
    'ผักสลัดรวม (ผักกาดหอม, ร็อคเก็ต)',
    'มะเขือเทศเชอร์รี่',
    'แตงกวา',
    'แครอทขูด',
    'เฟต้าชีส',
    'น้ำสลัดเลมอน-เฮิร์บ (น้ำมันมะกอก, น้ำมะนาว, ออริกาโน, เกลือ, พริกไทย)',
  ];

  @override
  void initState() {
    super.initState();
    // จำลองเวลารอ AI ประมวลผล 2 วินาที
    Future.delayed(Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          _isLoadingAI = false;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // ใช้รูปจากที่ส่งมา หรือรูปจำลอง
    final String menuImage =
        widget.menuItem['image'] ??
        'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=800&q=80';

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. รูปภาพด้านบนสุด (เต็มขอบ)
            Image.network(
              menuImage,
              width: double.infinity,
              height: 250,
              fit: BoxFit.cover,
            ),

            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 2. ชื่อเมนูและคะแนน
                  Text(
                    menuName,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'คะแนนสุขภาพ: 80%',
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade700),
                  ),
                  Text(
                    'คะแนนความอร่อย: 85%',
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade700),
                  ),
                  Text(
                    'คะแนนความเหมาะสม: 85%',
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade700),
                  ),
                  SizedBox(height: 25),

                  // 3. การ์ดส่วนประกอบ (แสดงทันที)
                  _buildCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'ส่วนประกอบ',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        SizedBox(height: 15),
                        ...ingredients
                            .map(
                              (ing) => Padding(
                                padding: const EdgeInsets.only(
                                  bottom: 8.0,
                                  left: 8.0,
                                ),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      '• ',
                                      style: TextStyle(
                                        fontSize: 16,
                                        color: Colors.grey.shade600,
                                        height: 1.4,
                                      ),
                                    ),
                                    Expanded(
                                      child: Text(
                                        ing,
                                        style: TextStyle(
                                          fontSize: 14,
                                          color: Colors.grey.shade700,
                                          height: 1.4,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            )
                            .toList(),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),

                  // ==========================================
                  // ส่วนที่รอ AI โหลด
                  // ==========================================
                  if (_isLoadingAI) ...[
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.all(40.0),
                        child: Column(
                          children: [
                            CircularProgressIndicator(color: Color(0xFFFF823A)),
                            SizedBox(height: 15),
                            Text(
                              'AI กำลังวิเคราะห์ข้อมูลโภชนาการ...',
                              style: TextStyle(color: Colors.grey.shade600),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ] else ...[
                    // 4. การ์ดข้อมูลโภชนาการ
                    _buildCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'ข้อมูลโภชนาการ (ต่อ 1 ที่)',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                          SizedBox(height: 20),
                          _buildNutritionRow('พลังงาน', '350 กิโลแคลอรี'),
                          _buildNutritionRow('โปรตีน', '30 กรัม'),
                          _buildNutritionRow('คาร์โบไฮเดรต', '15 กรัม'),
                          _buildNutritionRow('ไขมันรวม', '18 กรัม'),
                          _buildNutritionRow('ใยอาหาร', '5 กรัม'),
                          _buildNutritionRow('โซเดียม', '450 มิลลิกรัม'),
                        ],
                      ),
                    ),
                    SizedBox(height: 20),

                    // 5. การ์ดคำอธิบายจาก AI
                    _buildCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.smart_toy_outlined,
                                color: Color(0xFF6B4EFF),
                                size: 24,
                              ), // ไอคอนสีม่วง/น้ำเงิน
                              SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  'คำอธิบายจาก AI นักโภชนาการ',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black87,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 15),
                          Text(
                            'สลัดอกไก่ย่างจาก สลัดบาร์ "ใบเขียว" เป็นตัวเลือกที่ยอดเยี่ยมสำหรับผู้ที่ต้องการอาหารสุขภาพ ด้วยปริมาณโปรตีนสูงจากอกไก่ย่างซึ่งช่วยเสริมสร้างและซ่อมแซมกล้ามเนื้อ พร้อมด้วยไขมันต่ำและคาร์โบไฮเดรตในปริมาณที่เหมาะสมจากผักสดหลากหลายชนิด...\n\nจานนี้เหมาะสำหรับผู้ที่ต้องการควบคุมน้ำหนัก หรือผู้ที่ออกกำลังกายเป็นประจำ',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey.shade800,
                              height: 1.6,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 20),

                    // 6. การ์ดคำแนะนำ & เคล็ดลับการสั่ง
                    _buildCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'คำแนะนำ & เคล็ดลับการสั่ง',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                          SizedBox(height: 15),

                          Text(
                            'ตัวเลือกทดแทนที่ปลอดภัยกว่า',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                          SizedBox(height: 10),
                          _buildCheckList(
                            'เปลี่ยนจากน้ำสลัดบัลซามิกเป็นน้ำสลัดโยเกิร์ตไขมันต่ำเพื่อลดปริมาณน้ำตาลและไขมัน',
                          ),
                          _buildCheckList(
                            'เพิ่มผักใบเขียวเข้ม เช่น คะน้า หรือผักโขม เพื่อเพิ่มวิตามินและแร่ธาตุ',
                          ),
                          _buildCheckList(
                            'หากไม่ทานอกไก่ สามารถเปลี่ยนเป็นปลาแซลมอนย่างเพื่อเพิ่มกรดไขมันโอเมก้า 3',
                          ),
                          SizedBox(height: 15),

                          Text(
                            'เคล็ดลับการสั่งอาหาร',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                          SizedBox(height: 10),
                          _buildBulbList(
                            'แจ้งพนักงานว่าไม่ใส่น้ำสลัดเยอะเกินไป หรือขอแบบแยกถ้วย',
                          ),
                          _buildBulbList(
                            'ขอเพิ่มผักพิเศษโดยไม่คิดค่าใช้จ่ายเพิ่มเติม',
                          ),
                          _buildBulbList(
                            'หลีกเลี่ยงการเพิ่มท็อปปิ้งที่มีไขมันสูง เช่น ชีส หรือครูตองซ์',
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 30),

                    // 7. เมนูทดแทนที่ปลอดภัยกว่า (เลื่อนซ้ายขวา)
                    Text(
                      'เมนูทดแทนที่ปลอดภัยกว่า',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    SizedBox(height: 15),
                    Container(
                      height: 260, // ความสูงของการ์ดเมนูทดแทน
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: [
                          _buildAlternativeCard(
                            'สลัดควินัวกับถั่วชิกพี',
                            'เมนูมังสวิรัติที่อุดมด้วยโปรตีนจากควินัวและถั่วชิกพี พร้อมผักสดหลากหลายชนิด',
                            'คะแนนความเหมาะสม: 90%',
                            'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=500&q=80',
                          ),
                          _buildAlternativeCard(
                            'ปลาแซลมอนย่างซีอิ๊ว',
                            'ปลาแซลมอนย่างซอสซีอิ๊วโซเดียมต่ำ เสิร์ฟพร้อมผักต้ม',
                            'คะแนนความเหมาะสม: 88%',
                            'https://images.unsplash.com/photo-1467003909585-2f8a72700288?w=500&q=80',
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- Widget ย่อยเพื่อความสะอาดของโค้ด ---

  // กรอบการ์ดสีขาวขอบมนมีเงาบางๆ
  Widget _buildCard({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: child,
    );
  }

  // แถวข้อมูลโภชนาการ
  Widget _buildNutritionRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(fontSize: 14, color: Colors.grey.shade700),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  // ลิสต์ไอคอนติ๊กถูก
  Widget _buildCheckList(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.check_circle_outline,
            size: 20,
            color: Colors.grey.shade700,
          ),
          SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey.shade800,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ลิสต์ไอคอนหลอดไฟ
  Widget _buildBulbList(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.lightbulb_outline, size: 20, color: Colors.grey.shade700),
          SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey.shade800,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // การ์ดเมนูทดแทน (เลื่อนแนวนอน)
  Widget _buildAlternativeCard(
    String title,
    String desc,
    String score,
    String imageUrl,
  ) {
    return Container(
      width: 220,
      margin: EdgeInsets.only(right: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
            child: Image.network(
              imageUrl,
              height: 120,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 6),
                Text(
                  desc,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                    height: 1.3,
                  ),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 10),
                Text(
                  score,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

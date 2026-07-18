import 'package:flutter/material.dart';

class MenuDetailScreen extends StatefulWidget {
  final Map<String, dynamic> menuItem;
  MenuDetailScreen({required this.menuItem});

  @override
  _MenuDetailScreenState createState() => _MenuDetailScreenState();
}

class _MenuDetailScreenState extends State<MenuDetailScreen> {
  bool _isLoadingAI = true;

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
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) setState(() => _isLoadingAI = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    final String menuImage = widget.menuItem['image'] ??
        'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=800&q=80';

    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero image with back button
            Stack(
              children: [
                Image.network(
                  menuImage,
                  width: double.infinity,
                  height: 260,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    height: 260,
                    color: Colors.grey.shade300,
                  ),
                ),
                Container(
                  height: 260,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Color(0x55000000), Colors.transparent],
                      stops: [0.0, 0.5],
                    ),
                  ),
                ),
                Positioned(
                  top: MediaQuery.of(context).padding.top + 12,
                  left: 16,
                  child: GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.25),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.white.withOpacity(0.3)),
                      ),
                      child: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 18),
                    ),
                  ),
                ),
              ],
            ),

            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Name & scores
                  Text(
                    menuName,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF1A1A2E),
                      letterSpacing: -0.5,
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Score badges
                  Row(
                    children: [
                      _buildScoreBadge('สุขภาพ', '80%', const Color(0xFF43A047)),
                      const SizedBox(width: 8),
                      _buildScoreBadge('ความอร่อย', '85%', const Color(0xFFFF823A)),
                      const SizedBox(width: 8),
                      _buildScoreBadge('ความเหมาะสม', '85%', const Color(0xFF6B4EFF)),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Ingredients card
                  _buildCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: const Color(0xFF43A047).withOpacity(0.1),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Icon(Icons.eco_rounded, color: Color(0xFF43A047), size: 18),
                            ),
                            const SizedBox(width: 10),
                            const Text(
                              'ส่วนประกอบ',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF1A1A2E),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        ...ingredients.map(
                          (ing) => Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width: 6,
                                  height: 6,
                                  margin: const EdgeInsets.only(top: 6),
                                  decoration: const BoxDecoration(
                                    color: Color(0xFF43A047),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                const SizedBox(width: 10),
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
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // AI loading or content
                  if (_isLoadingAI)
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(32),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.04),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          const CircularProgressIndicator(color: Color(0xFFFF823A), strokeWidth: 3),
                          const SizedBox(height: 14),
                          Text(
                            'AI กำลังวิเคราะห์ข้อมูลโภชนาการ...',
                            style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
                          ),
                        ],
                      ),
                    )
                  else ...[
                    // Nutrition info
                    _buildCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFFF823A).withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Icon(Icons.bar_chart_rounded, color: Color(0xFFFF823A), size: 18),
                              ),
                              const SizedBox(width: 10),
                              const Text(
                                'ข้อมูลโภชนาการ (ต่อ 1 ที่)',
                                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Color(0xFF1A1A2E)),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          _buildNutritionRow('พลังงาน', '350 กิโลแคลอรี', const Color(0xFFE53935)),
                          _buildNutritionRow('โปรตีน', '30 กรัม', const Color(0xFF43A047)),
                          _buildNutritionRow('คาร์โบไฮเดรต', '15 กรัม', const Color(0xFFFF823A)),
                          _buildNutritionRow('ไขมันรวม', '18 กรัม', const Color(0xFF6B4EFF)),
                          _buildNutritionRow('ใยอาหาร', '5 กรัม', const Color(0xFF1E88E5)),
                          _buildNutritionRow('โซเดียม', '450 มิลลิกรัม', const Color(0xFFF06292)),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    // AI advice card
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF8B6FFF), Color(0xFF6B4EFF)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(18),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF6B4EFF).withOpacity(0.3),
                            blurRadius: 16,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(7),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: const Icon(Icons.smart_toy_rounded, color: Colors.white, size: 20),
                              ),
                              const SizedBox(width: 10),
                              const Text(
                                'คำอธิบายจาก AI นักโภชนาการ',
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 14),
                          Text(
                            'สลัดอกไก่ย่างจาก สลัดบาร์ "ใบเขียว" เป็นตัวเลือกที่ยอดเยี่ยมสำหรับผู้ที่ต้องการอาหารสุขภาพ ด้วยปริมาณโปรตีนสูงจากอกไก่ย่างซึ่งช่วยเสริมสร้างและซ่อมแซมกล้ามเนื้อ...\n\nจานนี้เหมาะสำหรับผู้ที่ต้องการควบคุมน้ำหนัก หรือผู้ที่ออกกำลังกายเป็นประจำ',
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.white.withOpacity(0.9),
                              height: 1.6,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Tips card
                    _buildCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                  color: Colors.amber.withOpacity(0.15),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Icon(Icons.lightbulb_rounded, color: Colors.amber.shade700, size: 18),
                              ),
                              const SizedBox(width: 10),
                              const Text(
                                'คำแนะนำ & เคล็ดลับการสั่ง',
                                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Color(0xFF1A1A2E)),
                              ),
                            ],
                          ),
                          const SizedBox(height: 14),
                          const Text(
                            'ตัวเลือกทดแทนที่ปลอดภัยกว่า',
                            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xFF1A1A2E)),
                          ),
                          const SizedBox(height: 8),
                          _buildCheckList('เปลี่ยนจากน้ำสลัดบัลซามิกเป็นน้ำสลัดโยเกิร์ตไขมันต่ำเพื่อลดปริมาณน้ำตาลและไขมัน'),
                          _buildCheckList('เพิ่มผักใบเขียวเข้ม เช่น คะน้า หรือผักโขม เพื่อเพิ่มวิตามินและแร่ธาตุ'),
                          _buildCheckList('หากไม่ทานอกไก่ สามารถเปลี่ยนเป็นปลาแซลมอนย่างเพื่อเพิ่มกรดไขมันโอเมก้า 3'),
                          const SizedBox(height: 10),
                          const Text(
                            'เคล็ดลับการสั่งอาหาร',
                            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xFF1A1A2E)),
                          ),
                          const SizedBox(height: 8),
                          _buildBulbList('แจ้งพนักงานว่าไม่ใส่น้ำสลัดเยอะเกินไป หรือขอแบบแยกถ้วย'),
                          _buildBulbList('ขอเพิ่มผักพิเศษโดยไม่คิดค่าใช้จ่ายเพิ่มเติม'),
                          _buildBulbList('หลีกเลี่ยงการเพิ่มท็อปปิ้งที่มีไขมันสูง เช่น ชีส หรือครูตองซ์'),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Alternative menus
                    const Text(
                      'เมนูทดแทนที่ปลอดภัยกว่า',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Color(0xFF1A1A2E)),
                    ),
                    const SizedBox(height: 14),
                    SizedBox(
                      height: 270,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: [
                          _buildAlternativeCard(
                            'สลัดควินัวกับถั่วชิกพี',
                            'เมนูมังสวิรัติที่อุดมด้วยโปรตีนจากควินัวและถั่วชิกพี พร้อมผักสดหลากหลายชนิด',
                            'ความเหมาะสม 90%',
                            'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=500&q=80',
                          ),
                          _buildAlternativeCard(
                            'ปลาแซลมอนย่างซีอิ๊ว',
                            'ปลาแซลมอนย่างซอสซีอิ๊วโซเดียมต่ำ เสิร์ฟพร้อมผักต้ม',
                            'ความเหมาะสม 88%',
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

  Widget _buildScoreBadge(String label, String value, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
          Text(
            label,
            style: TextStyle(fontSize: 10, color: color.withOpacity(0.8)),
          ),
        ],
      ),
    );
  }

  Widget _buildCard({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: child,
    );
  }

  Widget _buildNutritionRow(String label, String value, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 16,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(label, style: TextStyle(fontSize: 14, color: Colors.grey.shade700)),
          ),
          Text(
            value,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: Color(0xFF1A1A2E)),
          ),
        ],
      ),
    );
  }

  Widget _buildCheckList(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.check_circle_rounded, size: 18, color: Color(0xFF43A047)),
          const SizedBox(width: 10),
          Expanded(
            child: Text(text, style: TextStyle(fontSize: 13, color: Colors.grey.shade700, height: 1.4)),
          ),
        ],
      ),
    );
  }

  Widget _buildBulbList(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.lightbulb_rounded, size: 18, color: Colors.amber.shade600),
          const SizedBox(width: 10),
          Expanded(
            child: Text(text, style: TextStyle(fontSize: 13, color: Colors.grey.shade700, height: 1.4)),
          ),
        ],
      ),
    );
  }

  Widget _buildAlternativeCard(String title, String desc, String score, String imageUrl) {
    return Container(
      width: 210,
      margin: const EdgeInsets.only(right: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
            child: Image.network(
              imageUrl,
              height: 130,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(height: 130, color: Colors.grey.shade200),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF1A1A2E)),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  desc,
                  style: TextStyle(fontSize: 11, color: Colors.grey.shade600, height: 1.3),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: const Color(0xFF6B4EFF).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    score,
                    style: const TextStyle(fontSize: 11, color: Color(0xFF6B4EFF), fontWeight: FontWeight.w600),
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

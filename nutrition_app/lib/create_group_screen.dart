import 'package:flutter/material.dart';
import 'voting_screen.dart';

class CreateGroupScreen extends StatefulWidget {
  const CreateGroupScreen({Key? key}) : super(key: key);

  @override
  _CreateGroupScreenState createState() => _CreateGroupScreenState();
}

class _CreateGroupScreenState extends State<CreateGroupScreen> {
  // ตัวแปรสำหรับเก็บค่า State ต่างๆ ในหน้าจอ
  double _rating = 5.0;
  double _distance = 5.0;
  int _memberCount = 10;
  String _selectedFoodType = 'อาหารไทย';
  String _selectedVibe = 'ธรรมชาติ';

  final Color _primaryColor = const Color(0xFF6B66D8);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: Colors.black87,
            size: 20,
          ),
          onPressed: () => Navigator.pop(context), // กดย้อนกลับไปหน้าเดิม
        ),
        title: const Text(
          'สร้างกลุ่มใหม่',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black87,
            fontSize: 18,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        titleSpacing: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTitle('ชื่อกลุ่ม'),
            _buildTextField('ข้าวเที่ยงวันนี้'),
            const SizedBox(height: 24),

            _buildSectionTitle('วันและเวลา'),
            Row(
              children: [
                Expanded(
                  child: _buildIconTextField(
                    Icons.calendar_month,
                    'วันนี้, 1 ม.ค. 2567',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildIconTextField(Icons.access_time, '12:00 น.'),
                ),
              ],
            ),
            _buildHintText('เลือกวันและเวลาที่เหมาะสำหรับทุกคน'),
            const SizedBox(height: 24),

            _buildSectionTitle('ประเภทอาหาร'),
            _buildFoodTypeChips(),
            _buildHintText('เลือกประเภทอาหารที่ต้องการ'),
            const SizedBox(height: 24),

            _buildSectionTitle('งบประมาณ'),
            Row(
              children: [
                SizedBox(width: 120, child: _buildTextField('150')),
                const SizedBox(width: 12),
                const Text(
                  '฿',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            _buildHintText('เลือกช่วงราคาที่เหมาะสม'),
            const SizedBox(height: 24),

            _buildSectionTitle('บรรยากาศร้าน'),
            _buildVibeChips(),
            _buildHintText('เลือกบรรยากาศหรือสไตล์ร้านที่ต้องการ'),
            const SizedBox(height: 24),

            _buildSectionTitle('คะแนนขั้นต่ำ'),
            _buildSliderRow(
              _rating,
              5.0,
              (val) => setState(() => _rating = val),
              '${_rating.toStringAsFixed(1)}+',
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                _buildOutlineChoice('3.5+'),
                const SizedBox(width: 12),
                _buildOutlineChoice('4.0+'),
                const SizedBox(width: 12),
                _buildOutlineChoice('4.5+'),
              ],
            ),
            _buildHintText('เลือกคะแนนเฉลี่ยขั้นต่ำของร้านอาหาร'),
            const SizedBox(height: 24),

            _buildSectionTitle('ระยะทาง'),
            _buildSliderRow(
              _distance,
              20.0,
              (val) => setState(() => _distance = val),
              '${_distance.toInt()} กม.',
            ),
            _buildHintText('เลือกระยะทางสูงสุดจากตำแหน่งปัจจุบัน'),
            const SizedBox(height: 24),

            _buildSectionTitle('จำนวนสมาชิก'),
            _buildMemberCounter(),
            _buildHintText('ปรับจำนวนสมาชิกในกลุ่ม'),
            const SizedBox(height: 32),

            _buildSummaryCard(),
            const SizedBox(height: 24),

            _buildInviteCard(),
            const SizedBox(height: 40),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomActionBar(),
    );
  }

  // --- Helper Methods สำหรับสร้าง UI แต่ละส่วน ---

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Colors.black87,
        ),
      ),
    );
  }

  Widget _buildHintText(String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 8.0),
      child: Text(
        text,
        style: TextStyle(fontSize: 12, color: Colors.grey.shade500),
      ),
    );
  }

  Widget _buildTextField(String hint) {
    return TextField(
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: Colors.grey.shade400),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
      ),
    );
  }

  Widget _buildIconTextField(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(icon, color: _primaryColor, size: 20),
          const SizedBox(width: 8),
          Text(
            text,
            style: const TextStyle(fontSize: 14, color: Colors.black87),
          ),
        ],
      ),
    );
  }

  Widget _buildFoodTypeChips() {
    final types = ['อาหารไทย', 'ญี่ปุ่น', 'คาเฟ่', 'บุฟเฟต์'];
    return Wrap(
      spacing: 12,
      children: types.map((type) {
        final isSelected = _selectedFoodType == type;
        return ChoiceChip(
          label: Text(type),
          selected: isSelected,
          onSelected: (bool selected) {
            setState(() => _selectedFoodType = type);
          },
          selectedColor: const Color(0xFFF0E5EC),
          backgroundColor: Colors.grey.shade100,
          labelStyle: TextStyle(
            color: isSelected ? Colors.black87 : Colors.grey.shade700,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: BorderSide.none,
          ),
        );
      }).toList(),
    );
  }

  Widget _buildVibeChips() {
    final vibes = ['ทั่วไป', 'ธรรมชาติ', 'ปาร์ตี้', 'โมเดิร์น'];
    return Wrap(
      spacing: 12,
      children: vibes.map((vibe) {
        final isSelected = _selectedVibe == vibe;
        return ChoiceChip(
          label: Text(vibe),
          selected: isSelected,
          onSelected: (bool selected) {
            setState(() => _selectedVibe = vibe);
          },
          selectedColor: const Color(0xFFE8EAF6),
          backgroundColor: Colors.grey.shade100,
          labelStyle: TextStyle(
            color: isSelected ? Colors.black87 : Colors.grey.shade700,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: BorderSide.none,
          ),
        );
      }).toList(),
    );
  }

  Widget _buildSliderRow(
    double value,
    double max,
    ValueChanged<double> onChanged,
    String label,
  ) {
    return Row(
      children: [
        Expanded(
          child: SliderTheme(
            data: SliderThemeData(
              activeTrackColor: _primaryColor,
              inactiveTrackColor: Colors.grey.shade300,
              thumbColor: Colors.white,
              overlayColor: _primaryColor.withOpacity(0.1),
              trackHeight: 4,
            ),
            child: Slider(value: value, min: 0, max: max, onChanged: onChanged),
          ),
        ),
        SizedBox(
          width: 50,
          child: Text(
            label,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }

  Widget _buildOutlineChoice(String text) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(8),
        ),
        alignment: Alignment.center,
        child: Text(text, style: const TextStyle(fontSize: 14)),
      ),
    );
  }

  Widget _buildMemberCounter() {
    return Row(
      children: [
        _buildCounterButton(Icons.remove, () {
          if (_memberCount > 1) setState(() => _memberCount--);
        }),
        Expanded(
          child: Center(
            child: Text(
              '$_memberCount',
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ),
        ),
        _buildCounterButton(Icons.add, () {
          setState(() => _memberCount++);
        }),
      ],
    );
  }

  Widget _buildCounterButton(IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: _primaryColor),
      ),
    );
  }

  Widget _buildSummaryCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFF2F4FF),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'สรุปข้อกำหนด',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: _primaryColor,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'ข้าวเที่ยงวันนี้',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          _buildSummaryItem(
            Icons.people_outline,
            'จำนวนสมาชิก: $_memberCount คน',
          ),
          _buildSummaryItem(
            Icons.star_border,
            'คะแนนขั้นต่ำ: ${_rating.toStringAsFixed(1)}+',
          ),
          _buildSummaryItem(Icons.attach_money, 'งบประมาณ: 150 ฿'),
          _buildSummaryItem(
            Icons.camera_alt_outlined,
            'บรรยากาศ: $_selectedVibe',
          ),
          _buildSummaryItem(
            Icons.calendar_today_outlined,
            'วันและเวลา: วันนี้, 12:00 น.',
          ),
          const SizedBox(height: 12),
          Text(
            'สมาชิกในกลุ่ม:',
            style: TextStyle(fontSize: 12, color: _primaryColor),
          ),
          const SizedBox(height: 8),

          // ส่วนแสดงรูปโปรไฟล์ซ้อนทับกัน
          SizedBox(
            height: 36,
            child: Stack(
              children: [
                _buildOverlapAvatar('assets/robot.png', 0),
                _buildOverlapAvatar('assets/robot.png', 24),
                _buildOverlapAvatar('assets/robot.png', 48),
                Positioned(
                  left: 72,
                  child: Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: _primaryColor,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                    alignment: Alignment.center,
                    child: const Text(
                      '+7',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOverlapAvatar(String imagePath, double leftPos) {
    return Positioned(
      left: leftPos,
      child: Container(
        width: 36,
        height: 36,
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

  Widget _buildSummaryItem(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        children: [
          Icon(icon, size: 18, color: Colors.grey.shade700),
          const SizedBox(width: 12),
          Text(
            text,
            style: TextStyle(fontSize: 14, color: Colors.grey.shade800),
          ),
        ],
      ),
    );
  }

  Widget _buildInviteCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            spreadRadius: 0,
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(color: Colors.grey.shade100),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.link, color: Colors.grey.shade700),
              const SizedBox(width: 8),
              const Text(
                'เชิญชวนสมาชิก',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFF5F5F5),
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(
                    'สร้างรหัสเชิญ',
                    style: TextStyle(color: _primaryColor, fontSize: 14),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.share,
                    color: Colors.black87,
                    size: 18,
                  ),
                  label: const Text(
                    'แชร์',
                    style: TextStyle(color: Colors.black87, fontSize: 14),
                  ),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    side: BorderSide(color: Colors.grey.shade300),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBottomActionBar() {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            spreadRadius: 0,
            blurRadius: 10,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            flex: 1,
            child: OutlinedButton(
              onPressed: () => Navigator.pop(context),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                side: BorderSide(color: Colors.grey.shade300),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                'ยกเลิก',
                style: TextStyle(color: Colors.black87, fontSize: 16),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            flex: 2,
            child: ElevatedButton(
              onPressed: () {
                _showSuccessDialog(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: _primaryColor,
                elevation: 0,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                'สร้างกลุ่มและเลือกร้าน',
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --- ฟังก์ชันแสดง Alert Dialog ---
  void _showSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          elevation: 0,
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: _primaryColor, width: 2),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.15),
                  blurRadius: 20,
                  spreadRadius: 5,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Align(
                  alignment: Alignment.topRight,
                  child: InkWell(
                    onTap: () => Navigator.of(context).pop(),
                    child: const Icon(Icons.close, color: Colors.black87),
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'สร้างกลุ่มสำเร็จ!',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'เชิญเพื่อนของคุณเข้าร่วมโหวต\nเลือกร้านอาหารกันเถอะ!',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black54,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 24),
                Align(
                  alignment: Alignment.bottomRight,
                  child: TextButton(
                    onPressed: () {
                      Navigator.of(context).pop(); // ปิด Dialog
                      Navigator.push(
                        // เปิดหน้า Vote
                        context,
                        MaterialPageRoute(
                          builder: (context) => const VotingScreen(),
                        ),
                      );
                    },
                    child: Text(
                      'เข้าร่วม!',
                      style: TextStyle(
                        color: _primaryColor,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

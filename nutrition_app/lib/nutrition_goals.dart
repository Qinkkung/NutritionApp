import 'package:flutter/material.dart';
import 'package:nutrition_app/main_layout.dart';
import 'main_layout.dart';

class NutritionGoalsScreen extends StatefulWidget {
  @override
  _NutritionGoalsScreenState createState() => _NutritionGoalsScreenState();
}

class _NutritionGoalsScreenState extends State<NutritionGoalsScreen> {
  String selectedActivity = 'SEDENTARY';
  List<String> selectedDiets = [];
  List<String> selectedGoals = [];

  final List<Map<String, String>> activityOptions = [
    {'code': 'SEDENTARY', 'label': 'ไม่ออกเลย'},
    {'code': 'LIGHTLY_ACTIVE', 'label': 'เบา (ออกกำลังกายเบา 1-3 วัน/สัปดาห์)'},
    {
      'code': 'MODERATELY_ACTIVE',
      'label': 'ปานกลาง (ออกกำลังกาย 3-5 วัน/สัปดาห์)',
    },
    {
      'code': 'VERY_ACTIVE',
      'label': 'กระตือรือร้น (ออกกำลังกายหนัก 6-7 วัน/สัปดาห์)',
    },
    {
      'code': 'EXTRA_ACTIVE',
      'label': 'กระตือรือร้นมาก (ออกกำลังกาย 2 ครั้ง/วัน)',
    },
  ];

  final List<String> dbDietOptions = [
    'รับประทานอาหารทั่วไป',
    'มังสวิรัติ',
    'วีแกน',
    'ฮาลาล',
    'คีโต',
    'ไม่รับประทานหมู',
    'ไม่รับประทานแอลกอฮอล์',
    'อาหารไทย',
    'อาหารญี่ปุ่น',
  ];
  final List<String> dbGoalOptions = [
    'ลดน้ำหนัก',
    'เพิ่มกล้ามเนื้อ',
    'รักษาน้ำหนัก',
    'ดูแลสุขภาพทั่วไป',
    'ควบคุมระดับน้ำตาล',
    'ควบคุมความดัน',
    'ดูแลสุขภาพหัวใจ',
  ];

  void _validateAndSave() {
    if (selectedDiets.isEmpty || selectedGoals.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'กรุณาเลือกความต้องการอาหารและเป้าหมายอย่างน้อย 1 รายการ',
            style: TextStyle(
              fontWeight: FontWeight.w400,
              fontFamily: 'MyCustomFont',
            ),
          ),
          backgroundColor: Colors.red.shade400,
        ),
      );
      return;
    }

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => MainLayout(userName: 'kanyawi')),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF9FAFB),
      appBar: AppBar(
        backgroundColor: Color(0xFFF9FAFB),
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'เป้าหมายโภชนาการ',
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.w600,
            fontSize: 18,
            fontFamily: 'MyCustomFont',
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            _buildSectionCard(
              title: 'ระดับกิจกรรม',
              child: Column(
                children: activityOptions.map((activity) {
                  return Theme(
                    data: Theme.of(
                      context,
                    ).copyWith(unselectedWidgetColor: Colors.grey.shade400),
                    child: RadioListTile<String>(
                      title: Text(
                        activity['label']!,
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.black87,
                          fontWeight: FontWeight.w400,
                          fontFamily: 'MyCustomFont',
                        ),
                      ),
                      value: activity['code']!,
                      groupValue: selectedActivity,
                      activeColor: Color(0xFF6B4EFF),
                      contentPadding: EdgeInsets.zero,
                      dense: true,
                      onChanged: (value) =>
                          setState(() => selectedActivity = value!),
                    ),
                  );
                }).toList(),
              ),
            ),
            SizedBox(height: 20),

            _buildSectionCard(
              title: 'ความต้องการด้านอาหาร',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTextFieldLabel(
                    'ประเภทอาหารที่ทาน / สิ่งที่หลีกเลี่ยง',
                    isRequired: true,
                  ),
                  _buildSearchableCheckboxField(
                    hint: 'กดเพื่อเลือกรูปแบบอาหาร...',
                    options: dbDietOptions,
                    selectedItems: selectedDiets,
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),

            _buildSectionCard(
              title: 'เป้าหมายทางโภชนาการ',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTextFieldLabel(
                    'เป้าหมายของคุณ (เลือกได้มากกว่า 1)',
                    isRequired: true,
                  ),
                  _buildSearchableCheckboxField(
                    hint: 'กดเพื่อเลือกเป้าหมาย...',
                    options: dbGoalOptions,
                    selectedItems: selectedGoals,
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),

            Container(
              width: double.infinity,
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Color(0xFFF3F0FF),
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: Color(0xFFE0D4FF)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'สรุปการเผาผลาญพลังงาน',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                      fontFamily: 'MyCustomFont',
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'คำนวณโดยค่ามาตรฐาน',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey.shade600,
                      fontWeight: FontWeight.w400,
                      fontFamily: 'MyCustomFont',
                    ),
                  ),
                  SizedBox(height: 20),

                  Row(
                    children: [
                      Container(
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.show_chart,
                          color: Color(0xFF6B4EFF),
                          size: 24,
                        ),
                      ),
                      SizedBox(width: 15),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'BMR (อัตราการเผาผลาญพื้นฐาน)',
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.grey.shade700,
                              fontWeight: FontWeight.w500,
                              fontFamily: 'MyCustomFont',
                            ),
                          ),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.baseline,
                            textBaseline: TextBaseline.alphabetic,
                            children: [
                              Text(
                                '1,350',
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black87,
                                  fontFamily: 'MyCustomFont',
                                ),
                              ),
                              SizedBox(width: 5),
                              Text(
                                'Kcal/วัน',
                                style: TextStyle(
                                  fontSize: 13,
                                  color: Colors.grey.shade600,
                                  fontWeight: FontWeight.w400,
                                  fontFamily: 'MyCustomFont',
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 20),

                  Row(
                    children: [
                      Container(
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.local_fire_department_outlined,
                          color: Color(0xFFFF823A),
                          size: 24,
                        ),
                      ),
                      SizedBox(width: 15),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'TDEE (พลังงานที่ใช้ต่อวัน)',
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.grey.shade700,
                              fontWeight: FontWeight.w500,
                              fontFamily: 'MyCustomFont',
                            ),
                          ),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.baseline,
                            textBaseline: TextBaseline.alphabetic,
                            children: [
                              Text(
                                '2,025',
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black87,
                                  fontFamily: 'MyCustomFont',
                                ),
                              ),
                              SizedBox(width: 5),
                              Text(
                                'Kcal/วัน',
                                style: TextStyle(
                                  fontSize: 13,
                                  color: Colors.grey.shade600,
                                  fontWeight: FontWeight.w400,
                                  fontFamily: 'MyCustomFont',
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),

                  SizedBox(height: 20),
                  Text(
                    'ค่าเหล่านี้เป็นการประมาณการและควรปรึกษาผู้เชี่ยวชาญด้านสุขภาพ',
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors.grey.shade500,
                      fontWeight: FontWeight.w400,
                      fontFamily: 'MyCustomFont',
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _validateAndSave,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFFFF823A),
                  padding: EdgeInsets.symmetric(vertical: 18),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                child: Text(
                  'บันทึกข้อมูล',
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontFamily: 'MyCustomFont',
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionCard({required String title, required Widget child}) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 16,
              color: Colors.black87,
              fontFamily: 'MyCustomFont',
            ),
          ),
          SizedBox(height: 15),
          child,
        ],
      ),
    );
  }

  Widget _buildTextFieldLabel(String text, {bool isRequired = false}) =>
      Padding(
        padding: const EdgeInsets.only(bottom: 8.0),
        child: RichText(
          text: TextSpan(
            text: text,
            style: TextStyle(
              fontWeight: FontWeight.w500,
              color: Colors.black87,
              fontSize: 13,
              fontFamily: 'MyCustomFont',
            ),
            children: [
              if (isRequired)
                TextSpan(
                  text: ' *',
                  style: TextStyle(color: Colors.red),
                ),
            ],
          ),
        ),
      );

  Widget _buildSearchableCheckboxField({
    required String hint,
    required List<String> options,
    required List<String> selectedItems,
  }) {
    return GestureDetector(
      onTap: () => _showMultiSelectBottomSheet(hint, options, selectedItems),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 15, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                selectedItems.isEmpty ? hint : selectedItems.join(', '),
                style: TextStyle(
                  color: selectedItems.isEmpty
                      ? Colors.grey.shade400
                      : Colors.black87,
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  fontFamily: 'MyCustomFont',
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Icon(Icons.keyboard_arrow_down, color: Colors.grey.shade600),
          ],
        ),
      ),
    );
  }

  void _showMultiSelectBottomSheet(
    String title,
    List<String> allOptions,
    List<String> selectedItems,
  ) {
    List<String> tempSelected = List.from(selectedItems);
    String searchQuery = '';
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            List<String> filteredOptions = allOptions
                .where(
                  (opt) =>
                      opt.toLowerCase().contains(searchQuery.toLowerCase()),
                )
                .toList();
            return Container(
              height: MediaQuery.of(context).size.height * 0.7,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),
              padding: EdgeInsets.only(
                top: 20,
                left: 20,
                right: 20,
                bottom: MediaQuery.of(context).viewInsets.bottom + 20,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        title
                            .replaceAll('กดเพื่อเลือก', '')
                            .replaceAll('...', ''),
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'MyCustomFont',
                        ),
                      ),
                      IconButton(
                        icon: Icon(Icons.close, color: Colors.grey.shade600),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  TextField(
                    onChanged: (value) =>
                        setModalState(() => searchQuery = value),
                    style: TextStyle(
                      fontWeight: FontWeight.w400,
                      fontFamily: 'MyCustomFont',
                    ),
                    decoration: InputDecoration(
                      hintText: 'ค้นหา...',
                      hintStyle: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontFamily: 'MyCustomFont',
                      ),
                      prefixIcon: Icon(
                        Icons.search,
                        color: Colors.grey.shade400,
                      ),
                      contentPadding: EdgeInsets.symmetric(vertical: 0),
                      filled: true,
                      fillColor: Colors.grey.shade100,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  SizedBox(height: 15),
                  Expanded(
                    child: filteredOptions.isEmpty
                        ? Center(
                            child: Text(
                              'ไม่พบข้อมูล',
                              style: TextStyle(
                                color: Colors.grey,
                                fontWeight: FontWeight.w400,
                                fontFamily: 'MyCustomFont',
                              ),
                            ),
                          )
                        : ListView.builder(
                            itemCount: filteredOptions.length,
                            itemBuilder: (context, index) {
                              final option = filteredOptions[index];
                              final isChecked = tempSelected.contains(option);
                              return CheckboxListTile(
                                title: Text(
                                  option,
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w400,
                                    fontFamily: 'MyCustomFont',
                                  ),
                                ),
                                value: isChecked,
                                activeColor: Color(0xFF6B4EFF),
                                contentPadding: EdgeInsets.zero,
                                controlAffinity:
                                    ListTileControlAffinity.leading,
                                onChanged: (bool? value) {
                                  setModalState(() {
                                    value == true
                                        ? tempSelected.add(option)
                                        : tempSelected.remove(option);
                                  });
                                },
                              );
                            },
                          ),
                  ),
                  SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        setState(() {
                          selectedItems.clear();
                          selectedItems.addAll(tempSelected);
                        });
                        Navigator.pop(context);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF6B4EFF),
                        padding: EdgeInsets.symmetric(vertical: 18),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      child: Text(
                        'ยืนยัน',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                          fontFamily: 'MyCustomFont',
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}

// หน้า Dummy สำหรับให้เทสต์กดปุ่มบันทึกแล้วเด้งมาที่นี่ครับ (พี่สามารถลบได้เลยถ้ามีหน้าโฮมของจริงแล้ว)
class MockHomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('หน้าหลัก', style: TextStyle(fontFamily: 'MyCustomFont')),
      ),
      body: Center(
        child: Text(
          'ยินดีต้อนรับเข้าสู่แอป!\n(นี่คือหน้า Mockup)',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 20, fontFamily: 'MyCustomFont'),
        ),
      ),
    );
  }
}

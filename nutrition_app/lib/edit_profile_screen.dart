import 'package:flutter/material.dart';

class EditProfileScreen extends StatefulWidget {
  final Map<String, dynamic> currentData;

  EditProfileScreen({required this.currentData});

  @override
  _EditProfileScreenState createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late TextEditingController nameController;
  late TextEditingController ageController;
  late TextEditingController heightController;
  late TextEditingController weightController;

  String? selectedBloodType;
  String selectedGender = 'หญิง';

  List<String> selectedDiseases = [];
  List<String> selectedAllergies = [];

  List<String> dbDiseaseOptions = [];
  List<String> dbAllergyOptions = [];
  bool isLoadingData = true;

  @override
  void initState() {
    super.initState();
    // นำข้อมูลที่ถูกส่งมา ใส่ลงในฟอร์ม
    nameController = TextEditingController(text: widget.currentData['name']);
    ageController = TextEditingController(text: widget.currentData['age']);
    heightController = TextEditingController(
      text: widget.currentData['height'],
    );
    weightController = TextEditingController(
      text: widget.currentData['weight'],
    );
    selectedBloodType = widget.currentData['bloodType'];

    selectedDiseases = List<String>.from(
      widget.currentData['medicalConditions'] ?? [],
    );
    selectedAllergies = List<String>.from(
      widget.currentData['allergies'] ?? [],
    );

    _fetchDataFromAPI();
  }

  Future<void> _fetchDataFromAPI() async {
    await Future.delayed(Duration(milliseconds: 600));
    if (mounted) {
      setState(() {
        dbDiseaseOptions = [
          'เบาหวาน',
          'ความดันโลหิตสูง',
          'ความดันโลหิตต่ำ',
          'โรคไต',
          'ไขมันในเลือดสูง',
          'โรคหัวใจ',
          'โรคเกาต์',
          'โรคกระเพาะ',
          'กรดไหลย้อน',
          'โรคภูมิแพ้เกสรดอกไม้',
          'ไทรอยด์',
          'หอบหืด',
          'ไมเกรน',
          'รูมาตอยด์',
          'โลหิตจาง',
        ];
        dbAllergyOptions = [
          'กุ้ง',
          'ปู',
          'ปลาหมึก',
          'หอย',
          'ปลา',
          'ถั่วลิสง',
          'อัลมอนด์',
          'เม็ดมะม่วงหิมพานต์',
          'นมวัว',
          'ไข่',
          'ข้าวสาลี',
          'กลูเตน',
          'ถั่วเหลือง',
          'ยีสต์',
        ];
        isLoadingData = false;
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
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'แก้ไขโปรไฟล์',
          style: TextStyle(color: Colors.black87, fontWeight: FontWeight.w600),
        ),
      ),
      body: isLoadingData
          ? Center(child: CircularProgressIndicator(color: Color(0xFF6B4EFF)))
          : SingleChildScrollView(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  GestureDetector(
                    onTap: () {},
                    child: Center(
                      child: Stack(
                        children: [
                          CircleAvatar(
                            radius: 50,
                            backgroundImage: NetworkImage(
                              'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=500&q=80',
                            ),
                            backgroundColor: Colors.grey.shade200,
                          ),
                          Positioned(
                            bottom: 0,
                            right: 0,
                            child: Container(
                              padding: EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: Color(0xFF6B4EFF),
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.white,
                                  width: 2,
                                ),
                              ),
                              child: Icon(
                                Icons.camera_alt,
                                size: 16,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 30),

                  _buildSectionCard(
                    title: 'ข้อมูลส่วนตัว',
                    icon: Icons.person_outline,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildTextFieldLabel('ชื่อ-นามสกุล'),
                        _buildTextField(
                          controller: nameController,
                          hint: 'กรอกชื่อ-นามสกุล',
                        ),
                        SizedBox(height: 15),

                        _buildTextFieldLabel('อายุ'),
                        _buildTextField(
                          controller: ageController,
                          hint: 'กรอกอายุ',
                          isNumber: true,
                        ),
                        SizedBox(height: 15),

                        _buildTextFieldLabel('กรุ๊ปเลือด'),
                        _buildDropdown(),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),

                  _buildSectionCard(
                    title: 'ข้อมูลทางกายภาพ',
                    icon: Icons.monitor_weight_outlined,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildTextFieldLabel('ส่วนสูง (ซม.)'),
                        _buildTextField(
                          controller: heightController,
                          hint: 'เช่น 160',
                          isNumber: true,
                        ),
                        SizedBox(height: 15),
                        _buildTextFieldLabel('น้ำหนัก (กก.)'),
                        _buildTextField(
                          controller: weightController,
                          hint: 'เช่น 50',
                          isNumber: true,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),

                  _buildSectionCard(
                    title: 'ข้อมูลสุขภาพ',
                    icon: Icons.medical_services_outlined,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildTextFieldLabel('โรคประจำตัว/ข้อจำกัดด้านสุขภาพ'),
                        _buildSearchableCheckboxField(
                          hint: 'กดเพื่อเลือกโรคประจำตัว...',
                          options: dbDiseaseOptions,
                          selectedItems: selectedDiseases,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),

                  _buildSectionCard(
                    title: 'ประวัติแพ้อาหาร',
                    icon: Icons.healing_outlined,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildTextFieldLabel('แพ้อาหารชนิดใดบ้าง'),
                        _buildSearchableCheckboxField(
                          hint: 'กดเพื่อเลือกประวัติแพ้อาหาร...',
                          options: dbAllergyOptions,
                          selectedItems: selectedAllergies,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 40),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        Map<String, dynamic> newData = {
                          ...widget.currentData,
                          'name': nameController.text,
                          'age': ageController.text,
                          'height': heightController.text,
                          'weight': weightController.text,
                          'bloodType': selectedBloodType,
                          'medicalConditions': selectedDiseases,
                          'allergies': selectedAllergies,
                        };

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('อัปเดตข้อมูลโปรไฟล์เรียบร้อยแล้ว!'),
                          ),
                        );
                        Navigator.pop(context, newData);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF6B4EFF), // ใช้สีม่วง
                        padding: EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        'บันทึก',
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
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

  // --- Widgets ย่อย ---
  Widget _buildSectionCard({
    required String title,
    required IconData icon,
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: Color(0xFF6B4EFF)),
              SizedBox(width: 10),
              Text(
                title,
                style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
              ),
            ],
          ),
          SizedBox(height: 20),
          child,
        ],
      ),
    );
  }

  Widget _buildTextFieldLabel(String text) => Padding(
    padding: const EdgeInsets.only(bottom: 8.0),
    child: Text(
      text,
      style: TextStyle(fontWeight: FontWeight.w400, color: Colors.black87),
    ),
  );

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    bool isNumber = false,
  }) => TextField(
    controller: controller,
    keyboardType: isNumber ? TextInputType.number : TextInputType.text,
    style: TextStyle(fontWeight: FontWeight.w400),
    decoration: InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 14),
      contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 14),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: Color(0xFF6B4EFF)),
      ),
    ),
  );

  Widget _buildDropdown() => DropdownButtonFormField<String>(
    value: selectedBloodType,
    style: TextStyle(fontWeight: FontWeight.w400, color: Colors.black87),
    decoration: InputDecoration(
      contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 14),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: Color(0xFF6B4EFF)),
      ),
    ),
    items: [
      'A',
      'B',
      'AB',
      'O',
    ].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
    onChanged: (v) => setState(() => selectedBloodType = v),
  );

  Widget _buildSearchableCheckboxField({
    required String hint,
    required List<String> options,
    required List<String> selectedItems,
  }) {
    return GestureDetector(
      onTap: () {
        _showMultiSelectBottomSheet(hint, options, selectedItems);
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 15, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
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
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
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
                    decoration: InputDecoration(
                      hintText: 'ค้นหา...',
                      prefixIcon: Icon(
                        Icons.search,
                        color: Colors.grey.shade400,
                      ),
                      contentPadding: EdgeInsets.symmetric(vertical: 0),
                      filled: true,
                      fillColor: Colors.grey.shade100,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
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
                              style: TextStyle(color: Colors.grey),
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
                                    color: Colors.black87,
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
                        padding: EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: Text(
                        'ยืนยัน',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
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

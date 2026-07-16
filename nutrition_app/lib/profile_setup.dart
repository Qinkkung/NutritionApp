import 'package:flutter/material.dart';
import 'nutrition_goals.dart';

class ProfileSetupScreen extends StatefulWidget {
  @override
  _ProfileSetupScreenState createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends State<ProfileSetupScreen> {
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController heightController = TextEditingController();
  final TextEditingController weightController = TextEditingController();

  DateTime? selectedBirthDate;
  String selectedGender = 'ชาย'; // Default เป็นชายตามดีไซน์ล่าสุด
  String? selectedBloodType;

  List<String> selectedDiseases = [];
  List<String> selectedAllergies = [];
  Map<String, String> allergySeverities = {};

  bool isConsentGiven = false;
  bool isLoadingData = true;

  List<String> dbDiseaseOptions = [];
  List<String> dbAllergyOptions = [];
  final List<String> severityOptions = [
    'MILD',
    'MODERATE',
    'SEVERE',
    'UNKNOWN',
  ];

  @override
  void initState() {
    super.initState();
    _fetchDataFromAPI();
  }

  Future<void> _fetchDataFromAPI() async {
    await Future.delayed(Duration(milliseconds: 600));
    if (mounted) {
      setState(() {
        dbDiseaseOptions = [
          'ไม่มีโรคประจำตัว',
          'เบาหวาน',
          'ความดันโลหิตสูง',
          'ไขมันในเลือดสูง',
          'โรคไต',
          'โรคหัวใจ',
          'เกาต์',
          'กรดไหลย้อน',
        ];
        dbAllergyOptions = [
          'กุ้ง',
          'ปู',
          'ปลา',
          'ไข่',
          'นม',
          'ถั่วลิสง',
          'ถั่วเหลือง',
          'กลูเตน',
        ];
        isLoadingData = false;
      });
    }
  }

  Future<void> _selectBirthDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2000),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: Color(0xFF6B4EFF),
              onPrimary: Colors.white,
              onSurface: Colors.black,
            ),
            textTheme: TextTheme(
              bodyMedium: TextStyle(fontFamily: 'MyCustomFont'),
              titleMedium: TextStyle(fontFamily: 'MyCustomFont'),
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null && picked != selectedBirthDate) {
      setState(() {
        selectedBirthDate = picked;
      });
    }
  }

  void _validateAndProceed() {
    if (firstNameController.text.isEmpty ||
        lastNameController.text.isEmpty ||
        selectedBirthDate == null ||
        heightController.text.isEmpty ||
        weightController.text.isEmpty ||
        selectedBloodType == null ||
        selectedDiseases.isEmpty ||
        !isConsentGiven) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'กรุณากรอกข้อมูลที่มีเครื่องหมาย * ให้ครบถ้วน',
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

    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => NutritionGoalsScreen()),
    );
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
          'ข้อมูลส่วนตัว',
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.w600,
            fontSize: 18,
            fontFamily: 'MyCustomFont',
          ),
        ),
      ),
      body: isLoadingData
          ? Center(child: CircularProgressIndicator(color: Color(0xFFFF823A)))
          : SingleChildScrollView(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  // โลโก้หรือรูปโปรไฟล์
                  GestureDetector(
                    onTap: () => print('เปิดหน้าต่างเลือกรูปภาพ'),
                    child: Center(
                      child: Stack(
                        children: [
                          CircleAvatar(
                            radius: 50,
                            backgroundColor: Colors.grey.shade200,
                            child: Icon(
                              Icons.person,
                              size: 60,
                              color: Colors.grey.shade400,
                            ),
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
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _buildTextFieldLabel(
                                    'ชื่อ',
                                    isRequired: true,
                                  ),
                                  _buildTextField(
                                    controller: firstNameController,
                                    hint: 'ชื่อจริง',
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(width: 15),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _buildTextFieldLabel(
                                    'นามสกุล',
                                    isRequired: true,
                                  ),
                                  _buildTextField(
                                    controller: lastNameController,
                                    hint: 'นามสกุล',
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 15),

                        _buildTextFieldLabel(
                          'วัน/เดือน/ปีเกิด',
                          isRequired: true,
                        ),
                        GestureDetector(
                          onTap: () => _selectBirthDate(context),
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 15,
                              vertical: 14,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(15),
                              border: Border.all(color: Colors.grey.shade300),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  selectedBirthDate != null
                                      ? "${selectedBirthDate!.day}/${selectedBirthDate!.month}/${selectedBirthDate!.year}"
                                      : 'เลือกวันเกิด',
                                  style: TextStyle(
                                    color: selectedBirthDate != null
                                        ? Colors.black87
                                        : Colors.grey.shade400,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    fontFamily: 'MyCustomFont',
                                  ),
                                ),
                                Icon(
                                  Icons.calendar_today,
                                  color: Colors.grey.shade500,
                                  size: 18,
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(height: 15),

                        _buildTextFieldLabel('เพศ', isRequired: true),
                        Row(
                          children: [
                            _buildRadioOption('ชาย'),
                            SizedBox(width: 20),
                            _buildRadioOption('หญิง'),
                          ],
                        ),
                        SizedBox(height: 15),

                        _buildTextFieldLabel('กรุ๊ปเลือด', isRequired: true),
                        DropdownButtonFormField<String>(
                          value: selectedBloodType,
                          hint: Text(
                            'เลือกกรุ๊ปเลือด',
                            style: TextStyle(
                              color: Colors.grey.shade400,
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              fontFamily: 'MyCustomFont',
                            ),
                          ),
                          decoration: _inputDecoration(),
                          items: ['A', 'B', 'AB', 'O']
                              .map(
                                (e) => DropdownMenuItem(
                                  value: e,
                                  child: Text(
                                    e,
                                    style: TextStyle(
                                      fontWeight: FontWeight.w400,
                                      fontFamily: 'MyCustomFont',
                                    ),
                                  ),
                                ),
                              )
                              .toList(),
                          onChanged: (v) =>
                              setState(() => selectedBloodType = v),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),

                  _buildSectionCard(
                    title: 'ข้อมูลทางกายภาพ',
                    icon: Icons.monitor_weight_outlined,
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildTextFieldLabel(
                                'ส่วนสูง (ซม.)',
                                isRequired: true,
                              ),
                              _buildTextField(
                                controller: heightController,
                                hint: 'เช่น 160',
                                isNumber: true,
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 15),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildTextFieldLabel(
                                'น้ำหนัก (กก.)',
                                isRequired: true,
                              ),
                              _buildTextField(
                                controller: weightController,
                                hint: 'เช่น 50',
                                isNumber: true,
                              ),
                            ],
                          ),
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
                        _buildTextFieldLabel(
                          'โรคประจำตัว/ข้อจำกัดด้านสุขภาพ',
                          isRequired: true,
                        ),
                        _buildSearchableCheckboxField(
                          hint: 'กดเพื่อเลือก...',
                          options: dbDiseaseOptions,
                          selectedItems: selectedDiseases,
                        ),
                        SizedBox(height: 15),

                        _buildTextFieldLabel(
                          'ประวัติแพ้อาหาร (ถ้ามี)',
                          isRequired: false,
                        ),
                        _buildSearchableCheckboxField(
                          hint: 'กดเพื่อเลือก...',
                          options: dbAllergyOptions,
                          selectedItems: selectedAllergies,
                        ),

                        if (selectedAllergies.isNotEmpty) ...[
                          SizedBox(height: 10),
                          Container(
                            padding: EdgeInsets.all(15),
                            decoration: BoxDecoration(
                              color: Colors.grey.shade50,
                              borderRadius: BorderRadius.circular(15),
                              border: Border.all(color: Colors.grey.shade200),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'ระบุระดับความรุนแรงของการแพ้',
                                  style: TextStyle(
                                    color: Colors.black87,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 13,
                                    fontFamily: 'MyCustomFont',
                                  ),
                                ),
                                SizedBox(height: 10),
                                ...selectedAllergies.map((allergy) {
                                  if (!allergySeverities.containsKey(allergy)) {
                                    allergySeverities[allergy] = 'UNKNOWN';
                                  }
                                  return Padding(
                                    padding: const EdgeInsets.only(bottom: 8.0),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          '- $allergy',
                                          style: TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w400,
                                            fontFamily: 'MyCustomFont',
                                          ),
                                        ),
                                        SizedBox(
                                          width: 130,
                                          height: 40,
                                          child: DropdownButtonFormField<String>(
                                            value: allergySeverities[allergy],
                                            decoration: InputDecoration(
                                              contentPadding:
                                                  EdgeInsets.symmetric(
                                                    horizontal: 10,
                                                  ),
                                              border: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                                borderSide: BorderSide(
                                                  color: Colors.grey.shade300,
                                                ),
                                              ),
                                              focusedBorder: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                                borderSide: BorderSide(
                                                  color: Color(0xFF6B4EFF),
                                                ),
                                              ),
                                            ),
                                            items: severityOptions
                                                .map(
                                                  (e) => DropdownMenuItem(
                                                    value: e,
                                                    child: Text(
                                                      e,
                                                      style: TextStyle(
                                                        fontSize: 12,
                                                        fontWeight:
                                                            FontWeight.w400,
                                                        fontFamily:
                                                            'MyCustomFont',
                                                      ),
                                                    ),
                                                  ),
                                                )
                                                .toList(),
                                            onChanged: (v) => setState(
                                              () => allergySeverities[allergy] =
                                                  v!,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                }).toList(),
                              ],
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  SizedBox(height: 20),

                  Container(
                    decoration: BoxDecoration(
                      color: Colors.grey.shade50,
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: Colors.grey.shade200),
                    ),
                    child: CheckboxListTile(
                      title: RichText(
                        text: TextSpan(
                          text:
                              'ฉันยินยอมให้ระบบใช้ข้อมูลสุขภาพเพื่อวิเคราะห์อาหาร',
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.black87,
                            fontWeight: FontWeight.w400,
                            fontFamily: 'MyCustomFont',
                          ),
                          children: [
                            TextSpan(
                              text: ' *',
                              style: TextStyle(color: Colors.red),
                            ),
                          ],
                        ),
                      ),
                      value: isConsentGiven,
                      activeColor: Color(0xFF6B4EFF),
                      onChanged: (val) =>
                          setState(() => isConsentGiven = val ?? false),
                      controlAffinity: ListTileControlAffinity.leading,
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 0,
                      ),
                    ),
                  ),
                  SizedBox(height: 30),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _validateAndProceed,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFFFF823A),
                        padding: EdgeInsets.symmetric(vertical: 18),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      child: Text(
                        'ถัดไป',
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

  InputDecoration _inputDecoration() {
    return InputDecoration(
      contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 14),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide(color: Color(0xFF6B4EFF)),
      ),
    );
  }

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
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                  fontFamily: 'MyCustomFont',
                ),
              ),
            ],
          ),
          SizedBox(height: 20),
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

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    bool isNumber = false,
  }) => TextField(
    controller: controller,
    keyboardType: isNumber ? TextInputType.number : TextInputType.text,
    style: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w400,
      fontFamily: 'MyCustomFont',
    ),
    decoration: InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(
        color: Colors.grey.shade400,
        fontSize: 14,
        fontWeight: FontWeight.w400,
        fontFamily: 'MyCustomFont',
      ),
      contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 14),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide(color: Color(0xFF6B4EFF)),
      ),
    ),
  );

  Widget _buildRadioOption(String title) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Radio<String>(
        value: title,
        groupValue: selectedGender,
        activeColor: Color(0xFF6B4EFF),
        onChanged: (v) => setState(() => selectedGender = v!),
      ),
      Text(
        title,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          fontFamily: 'MyCustomFont',
        ),
      ),
    ],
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

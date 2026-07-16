import 'package:flutter/material.dart';
import 'restaurant_detail.dart';

class SearchScreen extends StatefulWidget {
  @override
  _SearchScreenState createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  TextEditingController _searchController = TextEditingController();

  // 1. ตั้งค่าเริ่มต้นให้ไม่มีการเลือกตัวกรองใดๆ
  String _selectedCategory = '';
  String _selectedHealthFilter = '';

  // 2. ฟังก์ชันจำลองการกรองข้อมูลและ AI แนะนำทางเลือก
  List<Map<String, dynamic>> get _filteredRestaurants {
    String query = _searchController.text.trim();

    // ถ้ายังไม่พิมพ์อะไร และไม่ได้กดตัวกรองอะไรเลย ให้คืนค่าลิสต์ว่าง
    if (query.isEmpty &&
        _selectedCategory.isEmpty &&
        _selectedHealthFilter.isEmpty) {
      return [];
    }

    // -----------------------------------------------------------------
    // ซีนาริโอจำลองความฉลาดของ AI (ตามที่คุณต้องการเป๊ะ!)
    // ค้นหา "ไก่ทอด" + ตัวกรอง "แคลอรี่ต่ำ" หรือ "อาหารคลีน"
    // -----------------------------------------------------------------
    if (query.contains('ไก่ทอด') &&
        (_selectedHealthFilter == 'แคลอรี่ต่ำ' ||
            _selectedCategory == 'อาหารคลีน')) {
      return [
        {
          'name': 'ร้านอร่อยเพื่อสุขภาพ',
          'type': 'อาหารไทย',
          'desc': 'เน้นวัตถุดิบสดใหม่ ปรุงรสอ่อน เหมาะสำหรับผู้ควบคุมน้ำหนัก',
          'score': '4.8',
          'image':
              'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=500&q=80',
          // ป้ายเตือนจาก AI
          'aiNote':
              'AI แนะนำ: ทางร้านมีเมนู "อกไก่อบสมุนไพรไร้น้ำมัน" ซึ่งแคลอรี่ต่ำและเป็นทางเลือกแทนไก่ทอดได้ค่ะ',
        },
        {
          'name': 'สลัดบาร์ "ใบเขียว"',
          'type': 'สลัดและอาหารตะวันตก',
          'desc': 'สร้างสลัดของคุณเอง เลือกท็อปปิ้งเพื่อสุขภาพได้ตามใจ',
          'score': '4.7',
          'image':
              'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=500&q=80',
          'aiNote':
              'AI แนะนำ: ลองเปลี่ยนจากไก่ทอด เป็น "สลัดอกไก่ย่างพริกไทยดำ" เพื่อคุมแคลอรี่ดูสิคะ',
        },
      ];
    }

    // ซีนาริโอทั่วไป (ดึงข้อมูลจำลองมาโชว์)
    return [
      {
        'name': 'ร้านอาหารญี่ปุ่น "ซูชิฟิต"',
        'type': 'อาหารญี่ปุ่น',
        'desc': 'ซูชิและซาซิมิสดใหม่ มีตัวเลือกข้าวกล้องและเมนูปลาเพื่อสุขภาพ',
        'score': '4.5',
        'image':
            'https://images.unsplash.com/photo-1579871494447-9811cf80d66c?w=500&q=80',
      },
      {
        'name': 'คาเฟ่ "โอ๊ตมีล"',
        'type': 'อาหารเช้าและเบเกอรี่',
        'desc': 'เมนูอาหารเช้าเน้นไฟเบอร์สูง พร้อมเบเกอรี่ธัญพืช',
        'score': '4.2',
        'image':
            'https://images.unsplash.com/photo-1490645935967-10de6ba17061?w=500&q=80',
      },
    ];
  }

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> results = _filteredRestaurants;

    return Scaffold(
      backgroundColor: Color(0xFFF9FAFB),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ---------------------------------------------------------
          // Header ส่วนค้นหา
          // ---------------------------------------------------------
          Container(
            padding: EdgeInsets.only(
              top: MediaQuery.of(context).padding.top + 10,
              left: 20,
              right: 20,
              bottom: 20,
            ),
            decoration: BoxDecoration(color: Color(0xFFF2C94C)),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // โลโก้ และปุ่มย้อนกลับ
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: Icon(
                            Icons.arrow_back,
                            color: Colors.white,
                            size: 24,
                          ),
                        ),
                        SizedBox(width: 15),
                        Container(
                          width: 35,
                          height: 35,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white,
                            image: DecorationImage(
                              image: AssetImage('assets/Logo.png'),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Icon(
                      Icons.filter_alt_outlined,
                      color: Colors.white,
                      size: 28,
                    ),
                  ],
                ),
                SizedBox(height: 15),
                // ช่องค้นหา (พิมพ์ได้จริง)
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 15),
                  height: 45,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.search, color: Colors.grey.shade600),
                      SizedBox(width: 10),
                      Expanded(
                        child: TextField(
                          controller: _searchController,
                          autofocus: true, // ให้คีย์บอร์ดเด้งขึ้นมาเลย
                          onChanged: (value) {
                            setState(() {}); // สั่งรีเฟรชหน้าจอตอนพิมพ์
                          },
                          decoration: InputDecoration(
                            hintText: 'ค้นหาร้านอาหารหรือเมนูสุขภาพ...',
                            hintStyle: TextStyle(
                              color: Colors.grey.shade500,
                              fontSize: 14,
                            ),
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                      // ปุ่มล้างข้อความ (ถ้ามีการพิมพ์)
                      if (_searchController.text.isNotEmpty)
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              _searchController.clear();
                            });
                          },
                          child: Icon(
                            Icons.close,
                            color: Colors.grey.shade400,
                            size: 20,
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // ---------------------------------------------------------
          // เนื้อหาหลัก (ตัวกรอง + ผลลัพธ์)
          // ---------------------------------------------------------
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'คุณกำลังมองหาอะไรอยู่?',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(height: 12),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _buildChip(
                          'อาหารคลีน',
                          _selectedCategory,
                          (val) => setState(() => _selectedCategory = val),
                        ),
                        _buildChip(
                          'แคลอรี่ต่ำ',
                          _selectedCategory,
                          (val) => setState(() => _selectedCategory = val),
                        ),
                        _buildChip(
                          'สุขภาพดี',
                          _selectedCategory,
                          (val) => setState(() => _selectedCategory = val),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 25),

                  Text(
                    'ตัวกรองสุขภาพ',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(height: 12),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _buildChip(
                          'แคลอรี่ต่ำ',
                          _selectedHealthFilter,
                          (val) => setState(() => _selectedHealthFilter = val),
                        ),
                        _buildChip(
                          'โปรตีนสูง',
                          _selectedHealthFilter,
                          (val) => setState(() => _selectedHealthFilter = val),
                          isOrange: true,
                        ),
                        _buildChip(
                          'ปราศจากกลูเตน',
                          _selectedHealthFilter,
                          (val) => setState(() => _selectedHealthFilter = val),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 25),

                  // ---------------------------------------------------------
                  // แสดงผลลัพธ์
                  // ---------------------------------------------------------
                  if (results.isEmpty)
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 40.0),
                        child: Column(
                          children: [
                            Icon(
                              Icons.search_rounded,
                              size: 60,
                              color: Colors.grey.shade300,
                            ),
                            SizedBox(height: 15),
                            Text(
                              'พิมพ์ชื่อเมนู หรือเลือกตัวกรอง\nเพื่อค้นหาร้านอาหารที่เหมาะกับคุณ',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.grey.shade500,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  else
                    ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: results.length,
                      itemBuilder: (context, index) {
                        return _buildRestaurantCard(results[index], context);
                      },
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --- Widgets ย่อย ---

  // ปรับแก้ระบบ Toggle ชิป (ถ้ากดซ้ำให้ยกเลิกการเลือก)
  Widget _buildChip(
    String label,
    String selectedValue,
    Function(String) onTap, {
    bool isOrange = false,
  }) {
    bool isSelected = selectedValue == label;
    return GestureDetector(
      onTap: () {
        // ถ้ากดตัวเดิม ให้เคลียร์ค่าเป็นค่าว่าง (Deselect) แต่ถ้ากดตัวใหม่ให้อัปเดตค่า
        onTap(isSelected ? '' : label);
      },
      child: Container(
        margin: EdgeInsets.only(right: 10),
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected
              ? (isOrange ? Color(0xFFF2A900) : Colors.grey.shade300)
              : Colors.grey.shade100,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? Colors.transparent : Colors.grey.shade200,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected && isOrange ? Colors.white : Colors.black87,
            fontSize: 13,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
      ),
    );
  }

  // การ์ดร้านอาหาร (เพิ่มป้ายเตือน AI Note)
  Widget _buildRestaurantCard(Map<String, dynamic> data, BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 15),
      padding: EdgeInsets.all(15),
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
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(
                  data['image'],
                  width: 80,
                  height: 80,
                  fit: BoxFit.cover,
                  // เพิ่ม errorBuilder ดักจับกรณีรูปโหลดไม่ขึ้น
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      width: 80,
                      height: 80,
                      color: Colors.grey.shade200,
                      child: Icon(
                        Icons.image_not_supported,
                        color: Colors.grey.shade400,
                      ),
                    );
                  },
                ),
              ),
              SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      data['name'],
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      data['type'],
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey.shade600,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      data['desc'],
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade500,
                        height: 1.3,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),

          // -------------------------------------------------------------
          // เช็คว่ามีข้อความแนะนำจาก AI หรือไม่ (ถ้ามีให้แสดงกรอบสีส้มอ่อน)
          // -------------------------------------------------------------
          if (data.containsKey('aiNote') && data['aiNote'] != null) ...[
            SizedBox(height: 15),
            Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Color(0xFFFFF3E0), // สีส้มอ่อน
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Color(0xFFFFCC80)),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.smart_toy, size: 18, color: Color(0xFFFF823A)),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      data['aiNote'],
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.orange.shade900,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],

          SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => RestaurantDetailScreen(
                          restaurant: {
                            'name': data['name'],
                            'image': data['image'],
                            'rating': data['score'],
                          },
                        ),
                      ),
                    );
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 8),
                    decoration: BoxDecoration(
                      border: Border.all(color: Color(0xFF6B4EFF)),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'ดูเมนูและคำแนะนำ',
                          style: TextStyle(
                            color: Color(0xFF6B4EFF),
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(width: 5),
                        Icon(
                          Icons.arrow_forward,
                          size: 16,
                          color: Color(0xFF6B4EFF),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(width: 10),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                decoration: BoxDecoration(
                  color: Color(0xFFF3F0FF),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  'สุขภาพ ${data['score']}',
                  style: TextStyle(
                    color: Color(0xFF6B4EFF),
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'restaurant_detail.dart';

class SearchScreen extends StatefulWidget {
  @override
  _SearchScreenState createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  TextEditingController _searchController = TextEditingController();
  String _selectedCategory = '';
  String _selectedHealthFilter = '';

  List<Map<String, dynamic>> get _filteredRestaurants {
    String query = _searchController.text.trim();
    if (query.isEmpty && _selectedCategory.isEmpty && _selectedHealthFilter.isEmpty) return [];

    if (query.contains('ไก่ทอด') &&
        (_selectedHealthFilter == 'แคลอรี่ต่ำ' || _selectedCategory == 'อาหารคลีน')) {
      return [
        {
          'name': 'ร้านอร่อยเพื่อสุขภาพ',
          'type': 'อาหารไทย',
          'desc': 'เน้นวัตถุดิบสดใหม่ ปรุงรสอ่อน เหมาะสำหรับผู้ควบคุมน้ำหนัก',
          'score': '4.8',
          'image': 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=500&q=80',
          'aiNote': 'AI แนะนำ: ทางร้านมีเมนู "อกไก่อบสมุนไพรไร้น้ำมัน" ซึ่งแคลอรี่ต่ำและเป็นทางเลือกแทนไก่ทอดได้ค่ะ',
        },
        {
          'name': 'สลัดบาร์ "ใบเขียว"',
          'type': 'สลัดและอาหารตะวันตก',
          'desc': 'สร้างสลัดของคุณเอง เลือกท็อปปิ้งเพื่อสุขภาพได้ตามใจ',
          'score': '4.7',
          'image': 'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=500&q=80',
          'aiNote': 'AI แนะนำ: ลองเปลี่ยนจากไก่ทอด เป็น "สลัดอกไก่ย่างพริกไทยดำ" เพื่อคุมแคลอรี่ดูสิคะ',
        },
      ];
    }

    return [
      {
        'name': 'ร้านอาหารญี่ปุ่น "ซูชิฟิต"',
        'type': 'อาหารญี่ปุ่น',
        'desc': 'ซูชิและซาซิมิสดใหม่ มีตัวเลือกข้าวกล้องและเมนูปลาเพื่อสุขภาพ',
        'score': '4.5',
        'image': 'https://images.unsplash.com/photo-1579871494447-9811cf80d66c?w=500&q=80',
      },
      {
        'name': 'คาเฟ่ "โอ๊ตมีล"',
        'type': 'อาหารเช้าและเบเกอรี่',
        'desc': 'เมนูอาหารเช้าเน้นไฟเบอร์สูง พร้อมเบเกอรี่ธัญพืช',
        'score': '4.2',
        'image': 'https://images.unsplash.com/photo-1490645935967-10de6ba17061?w=500&q=80',
      },
    ];
  }

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> results = _filteredRestaurants;

    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFFFE082), Color(0xFFFFD180)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(24),
                bottomRight: Radius.circular(24),
              ),
            ),
            padding: EdgeInsets.only(
              top: MediaQuery.of(context).padding.top + 12,
              left: 20,
              right: 20,
              bottom: 20,
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        width: 38,
                        height: 38,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.8),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(Icons.arrow_back_ios_new, color: Color(0xFF6B4500), size: 18),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                        image: const DecorationImage(
                          image: AssetImage('assets/Logo.png'),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const Spacer(),
                    Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.8),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(Icons.filter_alt_outlined, color: Color(0xFF6B4500), size: 20),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                // Search field
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.06),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.search_rounded, color: Colors.grey.shade400, size: 22),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextField(
                          controller: _searchController,
                          autofocus: true,
                          onChanged: (value) => setState(() {}),
                          decoration: InputDecoration(
                            hintText: 'ค้นหาร้านอาหารหรือเมนูสุขภาพ...',
                            hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 14),
                            border: InputBorder.none,
                            fillColor: Colors.transparent,
                            enabledBorder: InputBorder.none,
                            focusedBorder: InputBorder.none,
                            contentPadding: EdgeInsets.zero,
                          ),
                        ),
                      ),
                      if (_searchController.text.isNotEmpty)
                        GestureDetector(
                          onTap: () => setState(() => _searchController.clear()),
                          child: Container(
                            width: 24,
                            height: 24,
                            decoration: BoxDecoration(
                              color: Colors.grey.shade200,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(Icons.close, color: Colors.grey.shade500, size: 14),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Body
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'คุณกำลังมองหาอะไรอยู่?',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF1A1A2E),
                    ),
                  ),
                  const SizedBox(height: 10),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _buildChip('อาหารคลีน', _selectedCategory, (val) => setState(() => _selectedCategory = val)),
                        _buildChip('แคลอรี่ต่ำ', _selectedCategory, (val) => setState(() => _selectedCategory = val)),
                        _buildChip('สุขภาพดี', _selectedCategory, (val) => setState(() => _selectedCategory = val)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  const Text(
                    'ตัวกรองสุขภาพ',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF1A1A2E),
                    ),
                  ),
                  const SizedBox(height: 10),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _buildChip('แคลอรี่ต่ำ', _selectedHealthFilter, (val) => setState(() => _selectedHealthFilter = val)),
                        _buildChip('โปรตีนสูง', _selectedHealthFilter, (val) => setState(() => _selectedHealthFilter = val), isOrange: true),
                        _buildChip('ปราศจากกลูเตน', _selectedHealthFilter, (val) => setState(() => _selectedHealthFilter = val)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  if (results.isEmpty)
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 40),
                        child: Column(
                          children: [
                            Container(
                              width: 80,
                              height: 80,
                              decoration: BoxDecoration(
                                color: const Color(0xFFF5F5F5),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(Icons.search_rounded, size: 40, color: Colors.grey.shade300),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'พิมพ์ชื่อเมนู หรือเลือกตัวกรอง\nเพื่อค้นหาร้านอาหารที่เหมาะกับคุณ',
                              textAlign: TextAlign.center,
                              style: TextStyle(color: Colors.grey.shade500, fontSize: 14, height: 1.5),
                            ),
                          ],
                        ),
                      ),
                    )
                  else
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: results.length,
                      itemBuilder: (context, index) => _buildRestaurantCard(results[index], context),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChip(String label, String selectedValue, Function(String) onTap, {bool isOrange = false}) {
    bool isSelected = selectedValue == label;
    final Color selectedColor = isOrange ? const Color(0xFFFF823A) : const Color(0xFF6B4EFF);

    return GestureDetector(
      onTap: () => onTap(isSelected ? '' : label),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(right: 10),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? selectedColor : Colors.white,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: isSelected ? selectedColor : Colors.grey.shade300,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: selectedColor.withOpacity(0.25),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  )
                ]
              : [],
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.grey.shade700,
            fontSize: 13,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
      ),
    );
  }

  Widget _buildRestaurantCard(Map<String, dynamic> data, BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 14,
            offset: const Offset(0, 4),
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
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  data['image'],
                  width: 85,
                  height: 85,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    width: 85,
                    height: 85,
                    color: Colors.grey.shade200,
                    child: Icon(Icons.image_not_supported, color: Colors.grey.shade400),
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      data['name'],
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF1A1A2E),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF5F5F5),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        data['type'],
                        style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      data['desc'],
                      style: TextStyle(fontSize: 12, color: Colors.grey.shade500, height: 1.4),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),

          if (data.containsKey('aiNote') && data['aiNote'] != null) ...[
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFFFF8E1), Color(0xFFFFF3CD)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: const Color(0xFFFFCC80), width: 1),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFF823A).withOpacity(0.15),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Icon(Icons.smart_toy_rounded, size: 16, color: Color(0xFFFF823A)),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      data['aiNote'],
                      style: const TextStyle(fontSize: 12, color: Color(0xFF7A5000), height: 1.5),
                    ),
                  ),
                ],
              ),
            ),
          ],

          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: GestureDetector(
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
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      color: const Color(0xFF6B4EFF).withOpacity(0.08),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: const Color(0xFF6B4EFF).withOpacity(0.3)),
                    ),
                    child: const Row(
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
                        SizedBox(width: 4),
                        Icon(Icons.arrow_forward_rounded, size: 15, color: Color(0xFF6B4EFF)),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF8B6FFF), Color(0xFF6B4EFF)],
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.star_rounded, color: Colors.white, size: 14),
                    const SizedBox(width: 4),
                    Text(
                      data['score'],
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

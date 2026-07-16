import 'package:flutter/material.dart';

class FavoritesScreen extends StatefulWidget {
  @override
  _FavoritesScreenState createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  // จำลองข้อมูลรายการโปรด
  final List<Map<String, String>> favoriteItems = [
    {
      'name': 'ข้าวเหนียวหมูปิ้ง',
      'shop': 'ร้านหมูปิ้งเมืองนนท์',
      'desc':
          'อาหารไขมันสูง แคลอรี่ต่ำ', // ตามรูปเรฟเฟอเรนซ์ (แม้หมูปิ้งจริงๆ แคลจะสูงก็ตาม 555)
      'image':
          'https://images.unsplash.com/photo-1626082927389-6cd097cdc6ec?w=500&q=80',
      'isFavorite': 'true',
    },
    {
      'name': 'ไข่ลูกเขย',
      'shop': 'ร้านข้าวแกงป้ากะเทย',
      'desc': 'อาหารโปรตีนสูง รสชาติหวานนำ',
      'image':
          'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=500&q=80',
      'isFavorite': 'true',
    },
    {
      'name': 'น้ำตกเนื้อ',
      'shop': 'ร้านลาบยายมิด',
      'desc': 'อาหารโปรตีนสูง รสเผ็ด จัดจ้าน',
      'image':
          'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=500&q=80',
      'isFavorite': 'true',
    },
    {
      'name': 'ข้าวแกงกะหรี่ ไก่ทอด',
      'shop': 'ร้านครัวลุงหมี',
      'desc': 'อาหารโปรตีนสูง โซเดียมสูง',
      'image':
          'https://images.unsplash.com/photo-1604908176997-125f25cc6f3d?w=500&q=80',
      'isFavorite': 'true',
    },
    {
      'name': 'ข้าวมันไก่ผสม',
      'shop': 'ร้านข้าวมันไก่นายพันธุ์',
      'desc': 'อาหารโปรตีนสูง ไขมันต่ำ(ไก่ต้มไม่หนัง)',
      'image':
          'https://images.unsplash.com/photo-1490645935967-10de6ba17061?w=500&q=80',
      'isFavorite': 'true',
    },
  ];

  // ตัวแปรสำหรับ Filter ที่เลือก
  String selectedFilter = 'รวม';
  final List<String> filters = ['รวม', 'ที่เพิ่มใหม่', 'ประเภท', 'ร้านอาหาร'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(
          'Favorites',
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.search, color: Colors.grey.shade600),
            onPressed: () {
              // TODO: เปิดช่องค้นหา
            },
          ),
          SizedBox(width: 10),
        ],
      ),
      body: Column(
        children: [
          // 1. แถบ Filter ด้านบน
          Container(
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 15),
              itemCount: filters.length,
              itemBuilder: (context, index) {
                return _buildFilterChip(filters[index]);
              },
            ),
          ),
          SizedBox(height: 10),

          // 2. รายการอาหารโปรด
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.symmetric(horizontal: 20),
              itemCount: favoriteItems.length,
              separatorBuilder: (context, index) =>
                  SizedBox(height: 15), // ระยะห่างระหว่างรายการ
              itemBuilder: (context, index) {
                return _buildFavoriteItem(favoriteItems[index], index);
              },
            ),
          ),
        ],
      ),
    );
  }

  // --- Widget ย่อย ---

  // ปุ่ม Filter
  Widget _buildFilterChip(String label) {
    bool isSelected = selectedFilter == label;
    return Padding(
      padding: const EdgeInsets.only(right: 10),
      child: ChoiceChip(
        label: Text(label),
        labelStyle: TextStyle(
          color: isSelected ? Colors.black87 : Colors.grey.shade600,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
        backgroundColor: Colors.grey.shade100,
        selectedColor: Colors.grey.shade300, // สีเทาอ่อนตอนเลือก
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide.none,
        ),
        selected: isSelected,
        onSelected: (selected) {
          setState(() {
            selectedFilter = label;
          });
        },
      ),
    );
  }

  // รายการอาหารแต่ละบรรทัด
  Widget _buildFavoriteItem(Map<String, String> item, int index) {
    bool isFav = item['isFavorite'] == 'true';

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // รูปภาพ
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.network(
            item['image']!,
            width: 75,
            height: 75,
            fit: BoxFit.cover,
          ),
        ),
        SizedBox(width: 15),

        // ข้อมูลข้อความ
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item['name']!,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              SizedBox(height: 2),
              Text(
                item['shop']!,
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey.shade600,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 2),
              Text(
                item['desc']!,
                style: TextStyle(fontSize: 12, color: Colors.grey.shade500),
              ),
            ],
          ),
        ),

        // ปุ่มหัวใจ (สีม่วง)
        IconButton(
          icon: Icon(
            isFav ? Icons.favorite : Icons.favorite_border,
            color: Color(0xFF6B4EFF), // สีม่วงตามรูป
            size: 26,
          ),
          onPressed: () {
            setState(() {
              // สลับสถานะหัวใจ
              favoriteItems[index]['isFavorite'] = isFav ? 'false' : 'true';
            });
          },
        ),
      ],
    );
  }
}

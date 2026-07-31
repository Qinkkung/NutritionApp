import 'package:flutter/material.dart';

class FavoritesScreen extends StatefulWidget {
  @override
  _FavoritesScreenState createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  final List<Map<String, String>> favoriteItems = [
    {
      'name': 'ข้าวเหนียวหมูปิ้ง',
      'shop': 'ร้านหมูปิ้งเมืองนนท์',
      'desc': 'อาหารไขมันสูง แคลอรี่ต่ำ',
      'image': 'https://images.unsplash.com/photo-1626082927389-6cd097cdc6ec?w=500&q=80',
      'isFavorite': 'true',
    },
    {
      'name': 'ไข่ลูกเขย',
      'shop': 'ร้านข้าวแกงป้ากะเทย',
      'desc': 'อาหารโปรตีนสูง รสชาติหวานนำ',
      'image': 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=500&q=80',
      'isFavorite': 'true',
    },
    {
      'name': 'น้ำตกเนื้อ',
      'shop': 'ร้านลาบยายมิด',
      'desc': 'อาหารโปรตีนสูง รสเผ็ด จัดจ้าน',
      'image': 'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=500&q=80',
      'isFavorite': 'true',
    },
    {
      'name': 'ข้าวแกงกะหรี่ ไก่ทอด',
      'shop': 'ร้านครัวลุงหมี',
      'desc': 'อาหารโปรตีนสูง โซเดียมสูง',
      'image': 'https://images.unsplash.com/photo-1604908176997-125f25cc6f3d?w=500&q=80',
      'isFavorite': 'true',
    },
    {
      'name': 'ข้าวมันไก่ผสม',
      'shop': 'ร้านข้าวมันไก่นายพันธุ์',
      'desc': 'อาหารโปรตีนสูง ไขมันต่ำ(ไก่ต้มไม่หนัง)',
      'image': 'https://images.unsplash.com/photo-1490645935967-10de6ba17061?w=500&q=80',
      'isFavorite': 'true',
    },
  ];

  String selectedFilter = 'รวม';
  final List<String> filters = ['รวม', 'ที่เพิ่มใหม่', 'ประเภท', 'ร้านอาหาร'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Favorites',
          style: TextStyle(
            color: Color(0xFF1A1A2E),
            fontWeight: FontWeight.w700,
            fontSize: 22,
          ),
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            decoration: BoxDecoration(
              color: const Color(0xFFF5F5F5),
              borderRadius: BorderRadius.circular(10),
            ),
            child: IconButton(
              icon: Icon(Icons.search_rounded, color: Colors.grey.shade600, size: 22),
              onPressed: () {},
            ),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: const Color(0xFFEEEEEE)),
        ),
      ),
      body: Column(
        children: [
          // Filter chips
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: SizedBox(
              height: 38,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: filters.length,
                itemBuilder: (context, index) => _buildFilterChip(filters[index]),
              ),
            ),
          ),

          // List
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
              itemCount: favoriteItems.length,
              separatorBuilder: (context, index) => const SizedBox(height: 12),
              itemBuilder: (context, index) => _buildFavoriteItem(favoriteItems[index], index),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label) {
    bool isSelected = selectedFilter == label;
    return GestureDetector(
      onTap: () => setState(() => selectedFilter = label),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFFF823A) : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? const Color(0xFFFF823A) : Colors.grey.shade300,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: const Color(0xFFFF823A).withOpacity(0.25),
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
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
            fontSize: 13,
          ),
        ),
      ),
    );
  }

  Widget _buildFavoriteItem(Map<String, String> item, int index) {
    bool isFav = item['isFavorite'] == 'true';
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Image
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              item['image']!,
              width: 80,
              height: 80,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                width: 80,
                height: 80,
                color: Colors.grey.shade200,
              ),
            ),
          ),
          const SizedBox(width: 14),

          // Text info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item['name']!,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1A1A2E),
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  item['shop']!,
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey.shade600,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF5F5F5),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    item['desc']!,
                    style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
                  ),
                ),
              ],
            ),
          ),

          // Favorite button
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: isFav ? const Color(0xFF6B4EFF).withOpacity(0.1) : Colors.grey.shade100,
              shape: BoxShape.circle,
            ),
            child: IconButton(
              padding: EdgeInsets.zero,
              icon: Icon(
                isFav ? Icons.favorite_rounded : Icons.favorite_outline,
                color: const Color(0xFF6B4EFF),
                size: 20,
              ),
              onPressed: () {
                setState(() {
                  favoriteItems[index]['isFavorite'] = isFav ? 'false' : 'true';
                });
              },
            ),
          ),
        ],
      ),
    );
  }
}

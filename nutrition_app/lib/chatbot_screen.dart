import 'package:flutter/material.dart';

class ChatBotScreen extends StatefulWidget {
  @override
  _ChatBotScreenState createState() => _ChatBotScreenState();
}

class _ChatBotScreenState extends State<ChatBotScreen> {
  final TextEditingController _messageController = TextEditingController();

  // จำลองข้อความแชท (เรียงจากบนลงล่าง)
  List<Map<String, dynamic>> messages = [
    {
      'isUser': false,
      'text':
          'สวัสดี! ฉันคือ AI นักโภชนาการส่วนตัวของคุณ มีอะไรให้ฉันช่วยดูแลเรื่องโภชนาการหรือสุขภาพของคุณได้บ้าง?',
      'time': '10:00 น.',
    },
    {
      'isUser': true,
      'text': 'ฉันอยากหาเมนูอาหารเพื่อสุขภาพสำหรับวันนี้',
      'time': '10:01 น.',
    },
    {
      'isUser': false,
      'text':
          'แน่นอน! เพื่อให้ฉันแนะนำได้ดีที่สุด คุณมีข้อจำกัดด้านอาหารหรือแพ้อะไรเป็นพิเศษไหมคะ?',
      'time': '10:02 น.',
    },
  ];

  // คำถามแนะนำ
  final List<String> suggestions = [
    'ขอเมนูแนะนำ',
    'วันนี้กินอะไรดี',
    'เมนูโซเดียมต่ำ',
    'อาหารลดน้ำหนัก',
  ];

  void _sendMessage() {
    if (_messageController.text.trim().isNotEmpty) {
      setState(() {
        messages.add({
          'isUser': true,
          'text': _messageController.text,
          'time': '10:05 น.', // เวลาจำลอง
        });
        _messageController.clear();
        // ในระบบจริง จะต้องส่งไปหา API ของ AI ที่นี่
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
        titleSpacing: 0,
        title: Row(
          children: [
            CircleAvatar(
              backgroundColor: Colors.green.shade50,
              radius: 20,
              child: Icon(
                Icons.smart_toy,
                color: Colors.green.shade600,
                size: 24,
              ), // ไอคอน AI
            ),
            SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'AI นักโภชนาการ',
                  style: TextStyle(
                    color: Colors.black87,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                Text(
                  'ออนไลน์',
                  style: TextStyle(color: Colors.grey.shade500, fontSize: 12),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.more_horiz, color: Colors.black87),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          Divider(height: 1, color: Colors.grey.shade200),

          // 1. พื้นที่แสดงแชทและการ์ดข้อมูล
          Expanded(
            child: ListView(
              padding: EdgeInsets.all(20),
              children: [
                // แสดงข้อความทั้งหมด
                ...messages
                    .map(
                      (msg) => _buildChatBubble(
                        text: msg['text'],
                        isUser: msg['isUser'],
                        time: msg['time'],
                      ),
                    )
                    .toList(),

                SizedBox(height: 15),

                // 2. แถบคำถามแนะนำ (Suggestion Chips)
                Container(
                  height: 40,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: suggestions.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.only(right: 10),
                        child: ActionChip(
                          label: Text(
                            suggestions[index],
                            style: TextStyle(
                              color: Colors.grey.shade700,
                              fontSize: 13,
                            ),
                          ),
                          backgroundColor: Colors.grey.shade100,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                            side: BorderSide.none,
                          ),
                          onPressed: () {
                            _messageController.text = suggestions[index];
                            _sendMessage();
                          },
                        ),
                      );
                    },
                  ),
                ),

                SizedBox(height: 25),

                // 3. การ์ดข้อมูลเชิงลึก & เคล็ดลับส่วนตัว
                _buildInsightCard(),
              ],
            ),
          ),

          // 4. พื้นที่พิมพ์ข้อความด้านล่าง
          _buildBottomInputArea(),
        ],
      ),
    );
  }

  // --- Widgets ย่อย ---

  // บับเบิ้ลข้อความแชท
  Widget _buildChatBubble({
    required String text,
    required bool isUser,
    required String time,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Row(
        mainAxisAlignment: isUser
            ? MainAxisAlignment.end
            : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (!isUser) ...[
            CircleAvatar(
              backgroundColor: Colors.green.shade50,
              radius: 16,
              child: Icon(
                Icons.smart_toy,
                color: Colors.green.shade600,
                size: 18,
              ),
            ),
            SizedBox(width: 10),
          ],

          Flexible(
            child: Column(
              crossAxisAlignment: isUser
                  ? CrossAxisAlignment.end
                  : CrossAxisAlignment.start,
              children: [
                Container(
                  padding: EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: isUser ? Color(0xFF6B4EFF) : Colors.grey.shade100,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(16),
                      topRight: Radius.circular(16),
                      bottomLeft: isUser
                          ? Radius.circular(16)
                          : Radius.circular(0),
                      bottomRight: isUser
                          ? Radius.circular(0)
                          : Radius.circular(16),
                    ),
                  ),
                  child: Text(
                    text,
                    style: TextStyle(
                      color: isUser ? Colors.white : Colors.black87,
                      fontSize: 14,
                      height: 1.4,
                    ),
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  time,
                  style: TextStyle(color: Colors.grey.shade500, fontSize: 11),
                ),
              ],
            ),
          ),

          if (isUser) ...[
            SizedBox(width: 10),
            CircleAvatar(
              backgroundImage: NetworkImage(
                'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=100&q=80',
              ), // รูปโปรไฟล์ผู้ใช้จำลอง
              radius: 16,
            ),
          ],
        ],
      ),
    );
  }

  // การ์ดข้อมูลเชิงลึก
  Widget _buildInsightCard() {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'ข้อมูลเชิงลึก & เคล็ดลับส่วนตัว',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          SizedBox(height: 20),

          // เป้าหมาย
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.apple, color: Color(0xFF6B4EFF), size: 24),
              SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'เป้าหมายปัจจุบัน',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        color: Colors.black87,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'ลดน้ำหนัก 5 กิโลกรัมภายใน 2 เดือน',
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 15),

          // ระดับกิจกรรม
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.show_chart, color: Color(0xFF6B4EFF), size: 24),
              SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'ระดับกิจกรรม',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        color: Colors.black87,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'ปานกลาง (ออกกำลังกาย 3-5 ครั้ง/สัปดาห์)',
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          SizedBox(height: 20),
          Divider(color: Colors.grey.shade200),
          SizedBox(height: 15),

          Text(
            'เคล็ดลับสำหรับคุณ:',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14,
              color: Colors.black87,
            ),
          ),
          SizedBox(height: 10),
          _buildTipItem('ดื่มน้ำเปล่าให้เพียงพอต่อวัน เพื่อช่วยระบบเผาผลาญ'),
          _buildTipItem('เลือกโปรตีนไขมันต่ำ และคาร์โบไฮเดรตเชิงซ้อน'),
          _buildTipItem('วางแผนมื้ออาหารล่วงหน้า เพื่อควบคุมแคลอรี่ได้ดีขึ้น'),
        ],
      ),
    );
  }

  // รายการเคล็ดลับ (มีไอคอนเช็คถูก)
  Widget _buildTipItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.check_circle_outline,
            color: Colors.red.shade300,
            size: 20,
          ),
          SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                color: Colors.grey.shade700,
                fontSize: 13,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // แถบพิมพ์ข้อความด้านล่าง
  Widget _buildBottomInputArea() {
    return SafeArea(
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: Offset(0, -2),
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(Icons.attach_file, color: Colors.grey.shade500),
            SizedBox(width: 10),
            Expanded(
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 15),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(25),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: TextField(
                  controller: _messageController,
                  decoration: InputDecoration(
                    hintText: 'พิมพ์ข้อความของคุณที่นี่...',
                    hintStyle: TextStyle(
                      color: Colors.grey.shade500,
                      fontSize: 14,
                    ),
                    border: InputBorder.none,
                  ),
                ),
              ),
            ),
            SizedBox(width: 10),
            Icon(Icons.mic_none, color: Colors.grey.shade500),
            SizedBox(width: 10),
            GestureDetector(
              onTap: _sendMessage,
              child: Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Color(0xFF6B4EFF),
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.send, color: Colors.white, size: 20),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

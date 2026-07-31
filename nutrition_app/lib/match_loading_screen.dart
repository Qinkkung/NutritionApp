import 'package:flutter/material.dart';
import 'match_found_screen.dart';

class MatchLoadingScreen extends StatefulWidget {
  const MatchLoadingScreen({Key? key}) : super(key: key);

  @override
  _MatchLoadingScreenState createState() => _MatchLoadingScreenState();
}

class _MatchLoadingScreenState extends State<MatchLoadingScreen> {
  @override
  void initState() {
    super.initState();
    // จำลองการใช้เวลาคำนวณ 3 วินาที แล้วค่อยเปลี่ยนหน้า
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const MatchFoundScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircularProgressIndicator(color: Color(0xFF6B66D8)),
            const SizedBox(height: 24),
            Text(
              'กำลังคำนวณร้านที่ใช่สำหรับทุกคน...',
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey.shade700,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'profile_setup.dart'; // นำเข้าหน้า Profile Setup

class RegisterScreen extends StatefulWidget {
  @override
  _RegisterScreenState createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _obscurePassword = true;
  bool _isAccepted = false;
  String? _usernameError;

  void _checkUsername(String value) {
    if (RegExp(r'[ก-๙เแโใไะาอิอีอึอือุอู]').hasMatch(value)) {
      setState(() {
        _usernameError = 'กรุณาใช้ชื่อผู้ใช้เป็นภาษาอังกฤษเท่านั้น';
      });
    } else {
      setState(() {
        _usernameError = null;
      });
    }
  }

  void _handleRegister() {
    if (_formKey.currentState!.validate() &&
        _isAccepted &&
        _usernameError == null) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => ProfileSetupScreen()),
      );
    } else if (!_isAccepted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'กรุณายอมรับข้อตกลงและเงื่อนไขก่อนดำเนินการต่อ',
            style: TextStyle(
              fontFamily: 'MyCustomFont',
            ), // แก้เป็น MyCustomFont
          ),
          backgroundColor: Colors.red.shade400,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF9FAFB),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 10),

              // 1. โลโก้แอปพลิเคชัน (ตามที่พี่ออกแบบไว้)
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xFFFF823A),
                  image: DecorationImage(
                    image: AssetImage('assets/Logo.png'),
                    fit: BoxFit.cover,
                  ),
                  border: Border.all(color: Color(0xFFFF823A), width: 2),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 10,
                      offset: Offset(0, 5),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 30),

              // 2. ส่วนหัวข้อความ
              Text(
                'Nice to see you',
                style: TextStyle(
                  fontFamily: 'MyCustomFont', // แก้เป็น MyCustomFont
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  color: Colors.black87,
                ),
              ),
              SizedBox(height: 8),
              Text(
                'สร้างบัญชีของคุณ',
                style: TextStyle(
                  fontFamily: 'MyCustomFont', // แก้เป็น MyCustomFont
                  fontSize: 16,
                  color: Colors.grey.shade500,
                  fontWeight: FontWeight.w400,
                ),
              ),
              SizedBox(height: 40),

              // 3. ช่องกรอกชื่อผู้ใช้ (Username)
              TextFormField(
                controller: _usernameController,
                onChanged: _checkUsername,
                style: TextStyle(
                  fontFamily: 'MyCustomFont',
                ), // แก้เป็น MyCustomFont
                decoration: InputDecoration(
                  hintText: 'ชื่อผู้ใช้',
                  hintStyle: TextStyle(
                    color: Colors.grey.shade400,
                    fontFamily: 'MyCustomFont',
                  ),
                  prefixIcon: Icon(
                    Icons.person_outline,
                    color: Colors.grey.shade400,
                  ),
                  errorText: _usernameError,
                  errorStyle: TextStyle(
                    fontFamily: 'MyCustomFont',
                    color: Colors.red.shade400,
                  ),
                  contentPadding: EdgeInsets.symmetric(vertical: 18),
                  filled: true,
                  fillColor: Colors.white,
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(color: Colors.grey.shade300),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(color: Color(0xFF38B6FF)),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(color: Colors.red.shade300),
                  ),
                  focusedErrorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(color: Colors.red.shade400),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'กรุณากรอกชื่อผู้ใช้';
                  }
                  return null;
                },
              ),
              SizedBox(height: 20),

              // 4. ช่องกรอกอีเมล (Email)
              TextFormField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                style: TextStyle(
                  fontFamily: 'MyCustomFont',
                ), // แก้เป็น MyCustomFont
                decoration: InputDecoration(
                  hintText: 'อีเมล',
                  hintStyle: TextStyle(
                    color: Colors.grey.shade400,
                    fontFamily: 'MyCustomFont',
                  ),
                  prefixIcon: Icon(
                    Icons.email_outlined,
                    color: Colors.grey.shade400,
                  ),
                  errorStyle: TextStyle(
                    fontFamily: 'MyCustomFont',
                    color: Colors.red.shade400,
                  ),
                  contentPadding: EdgeInsets.symmetric(vertical: 18),
                  filled: true,
                  fillColor: Colors.white,
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(color: Colors.grey.shade300),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(color: Color(0xFF38B6FF)),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(color: Colors.red.shade300),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'กรุณากรอกอีเมล';
                  } else if (!value.contains('@')) {
                    return 'รูปแบบอีเมลไม่ถูกต้อง';
                  }
                  return null;
                },
              ),
              SizedBox(height: 20),

              // 5. ช่องกรอกรหัสผ่าน (Password)
              TextFormField(
                controller: _passwordController,
                obscureText: _obscurePassword,
                style: TextStyle(
                  fontFamily: 'MyCustomFont',
                ), // แก้เป็น MyCustomFont
                decoration: InputDecoration(
                  hintText: 'รหัสผ่าน',
                  hintStyle: TextStyle(
                    color: Colors.grey.shade400,
                    fontFamily: 'MyCustomFont',
                  ),
                  prefixIcon: Icon(
                    Icons.lock_outline,
                    color: Colors.grey.shade400,
                  ),
                  errorStyle: TextStyle(
                    fontFamily: 'MyCustomFont',
                    color: Colors.red.shade400,
                  ),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscurePassword
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      color: Colors.grey.shade400,
                    ),
                    onPressed: () {
                      setState(() {
                        _obscurePassword = !_obscurePassword;
                      });
                    },
                  ),
                  contentPadding: EdgeInsets.symmetric(vertical: 18),
                  filled: true,
                  fillColor: Colors.white,
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(color: Colors.grey.shade300),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(color: Color(0xFF38B6FF)),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(color: Colors.red.shade300),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'กรุณากรอกรหัสผ่าน';
                  } else if (value.length < 6) {
                    return 'รหัสผ่านต้องมีอย่างน้อย 6 ตัวอักษร';
                  }
                  return null;
                },
              ),
              SizedBox(height: 20),

              // 6. ส่วนยอมรับข้อตกลงและเงื่อนไข
              Row(
                children: [
                  Checkbox(
                    value: _isAccepted,
                    activeColor: Color(0xFF38B6FF),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                    onChanged: (value) {
                      setState(() {
                        _isAccepted = value ?? false;
                      });
                    },
                  ),
                  Expanded(
                    child: RichText(
                      text: TextSpan(
                        text: 'ฉันยอมรับ ',
                        style: TextStyle(
                          color: Colors.black87,
                          fontSize: 14,
                          fontFamily: 'MyCustomFont',
                        ), // แก้เป็น MyCustomFont
                        children: [
                          TextSpan(
                            text: 'ข้อตกลงและเงื่อนไข',
                            style: TextStyle(
                              color: Color(0xFF38B6FF),
                              fontWeight: FontWeight.w500,
                              fontFamily: 'MyCustomFont',
                            ), // แก้เป็น MyCustomFont
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 30),

              // 7. ปุ่มดำเนินการต่อ
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _handleRegister,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFFFF823A),
                    padding: EdgeInsets.symmetric(vertical: 18),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    'ดำเนินการต่อ',
                    style: TextStyle(
                      fontFamily: 'MyCustomFont', // แก้เป็น MyCustomFont
                      fontSize: 18,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}

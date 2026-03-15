import 'package:flutter/material.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  bool _isAgreed = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 80, bottom: 40),
              child: Center(
                child: Image.asset(
                  'assets/images/elmasar.png',
                  height: 120,
                  width: 120,
                ),
              ),
            ),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(30),
              decoration: const BoxDecoration(
                color: Colors.indigo,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(40),
                  topRight: Radius.circular(40),
                ),
              ),
              child: Column(
                children: [
                  _buildInputField("الاسم الكامل", Icons.person_outline),
                  const SizedBox(height: 15),
                  _buildInputField("البريد الإلكتروني", Icons.email_outlined),
                  const SizedBox(height: 15),
                  _buildInputField("رقم الموبايل مع رمز الدولة بدون (+)", Icons.phone_android_outlined),
                  const SizedBox(height: 15),
                  _buildInputField("كلمة المرور", Icons.lock_outline, isPassword: true),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      const Text(
                        "أوافق على الشروط والأحكام",
                        style: TextStyle(color: Colors.white, fontSize: 13),
                      ),
                      Checkbox(
                        value: _isAgreed,
                        onChanged: (val) {
                          setState(() {
                            _isAgreed = val!;
                          });
                        },
                        side: const BorderSide(color: Colors.white),
                        activeColor: Colors.white,
                        checkColor: Colors.indigo,
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  _buildButton("إنشاء حساب"),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: const Text(
                          "تسجيل دخول",
                          style: TextStyle(
                            color: Colors.orangeAccent,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ),
                      const SizedBox(width: 5),
                      const Text("لديك حساب؟", style: TextStyle(color: Colors.white70)),
                    ],
                  ),
                  const SizedBox(height: 50),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  Widget _buildInputField(String hint, IconData icon, {bool isPassword = false}) {
    return TextField(
      textAlign: TextAlign.right,
      obscureText: isPassword,
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.white,
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
        prefixIcon: isPassword ? const Icon(Icons.visibility_outlined, color: Colors.grey) : null,
        suffixIcon: Icon(icon, color: Colors.indigo),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _buildButton(String title) {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFF5F5F5),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        ),
        child: Text(
          title,
          style: const TextStyle(color: Colors.indigo, fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  Widget _buildBottomNavBar() {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      currentIndex: 3,
      selectedItemColor: Colors.indigo,
      unselectedItemColor: Colors.grey,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: ""),
        BottomNavigationBarItem(icon: Icon(Icons.calendar_month_outlined), label: ""),
        BottomNavigationBarItem(icon: Icon(Icons.notifications_none), label: ""),
        BottomNavigationBarItem(icon: Icon(Icons.home), label: ""),
      ],
    );
  }
}
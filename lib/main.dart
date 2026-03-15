import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: LoginScreen(),
  ));
}

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Column(
        children: [

          Padding(
            padding: const EdgeInsets.only(top: 80, bottom: 40),
            child: Center(
              child: Image.asset(
                'assets/images/elmasar.png',
                height: 150,
                width: 150,
              ),
            ),
          ),


          Expanded(
            child: Container(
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
                  const Text(
                    "أهلاً بك نحن سعداء بعودتك",
                    style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    "من فضلك قم بتسجيل الدخول",
                    style: TextStyle(color: Colors.white70, fontSize: 16),
                  ),
                  const SizedBox(height: 40),


                  _buildInputField("رقم الهاتف", Icons.person_outline),
                  const SizedBox(height: 20),
                  _buildInputField("كلمة المرور", Icons.lock_outline, isPassword: true),


                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {},
                      child: const Text("هل نسيت كلمة المرور؟", style: TextStyle(color: Colors.white70)),
                    ),
                  ),

                  const SizedBox(height: 20),


                  _buildLoginButton("تسجيل الدخول"),

                  const SizedBox(height: 20),


                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      GestureDetector(
                        onTap: () {},
                        child: const Text(
                          "إنشاء حساب",
                          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                      ),
                      const SizedBox(width: 5),
                      const Text("ليس لديك حساب؟", style: TextStyle(color: Colors.white70)),
                    ],
                  ),
                  const SizedBox(height: 50),
                ],
              ),
            ),
          ),
        ],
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
        hintStyle: const TextStyle(color: Colors.grey),
        prefixIcon: isPassword ? const Icon(Icons.visibility_outlined, color: Color(0xFF137D9E)) : null,
        suffixIcon: Icon(icon, color: const Color(0xFF137D9E)),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _buildLoginButton(String title) {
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
          style: const TextStyle(color: Color(0xFF137D9E), fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }


  Widget _buildBottomNavBar() {
    return BottomNavigationBar(

      currentIndex: 3,
      selectedItemColor: const Color(0xFF137D9E),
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
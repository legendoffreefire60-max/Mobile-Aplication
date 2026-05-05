import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'splash.dart';
import 'register.dart';
import 'menu.dart'; // Pastikan DashboardScreen ada di file ini

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aplikasi BONOLEH',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.brown,
        fontFamily: 'Roboto',
      ),
      home: const SplashScreen(),
    );
  }
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  
  bool _obscurePassword = true;

  // Warna Tema BONOLEH
  final Color darkBrown = const Color(0xFF4E342E);
  final Color primaryBrown = const Color(0xFFA1887F);

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // --- FUNGSI LOGIN FIXED ---
  Future<void> _login() async {
    String inputUser = _usernameController.text.trim(); // Bersihkan spasi
    String inputPass = _passwordController.text;

    if (inputUser.isNotEmpty && inputPass.isNotEmpty) {
      final prefs = await SharedPreferences.getInstance();
      
      // Mengambil data yang disimpan saat Register
      String? registeredUsername = prefs.getString('username');
      String? registeredPassword = prefs.getString('password');

      // 1. Cek apakah database lokal kosong
      if (registeredUsername == null || registeredPassword == null) {
        _showErrorSnackBar('Akun belum terdaftar. Daftar dulu di bawah bro!');
        return;
      }

      // 2. Validasi kecocokan data
      if (inputUser == registeredUsername && inputPass == registeredPassword) {
        
        // Simpan status session login
        await prefs.setBool('isLoggedIn', true);

        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Login Berhasil! Selamat Datang.', style: TextStyle(fontWeight: FontWeight.bold)),
            backgroundColor: const Color(0xFF5D4037),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            duration: const Duration(seconds: 1),
          ),
        );
        
        // Pindah ke Dashboard
        Future.delayed(const Duration(seconds: 1), () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const DashboardScreen()),
          );
        });
      } else {
        _showErrorSnackBar('Username atau Password salah!');
      }
    } else {
      _showErrorSnackBar('Lengkapi data login kamu!');
    }
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.error_outline, color: Colors.white),
            const SizedBox(width: 10),
            Expanded(child: Text(message)),
          ],
        ),
        backgroundColor: Colors.redAccent.shade400,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFFFF8E1), 
              Color(0xFFFFECB3), 
              Color(0xFFD7CCC8), 
              Color(0xFFA1887F), 
            ],
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(height: 40),
                  // Logo
                  Container(
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.85),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(color: darkBrown.withOpacity(0.15), blurRadius: 25, offset: const Offset(0, 10))
                      ],
                    ),
                    child: Icon(Icons.shopping_bag_rounded, size: 75, color: darkBrown),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'BONOLEH',
                    style: TextStyle(fontSize: 32, fontWeight: FontWeight.w900, color: darkBrown, letterSpacing: 2.0),
                  ),
                  const SizedBox(height: 45),
                  // Form Card
                  Container(
                    padding: const EdgeInsets.all(32.0),
                    decoration: BoxDecoration(
                      color: Colors.white, 
                      borderRadius: BorderRadius.circular(28),
                      boxShadow: [BoxShadow(color: darkBrown.withOpacity(0.08), blurRadius: 30, offset: const Offset(0, 15))],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Selamat Datang!', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: darkBrown)),
                        const SizedBox(height: 30),
                        // Input Email/Username
                        _buildInputField(
                          controller: _usernameController, 
                          icon: Icons.email_outlined, 
                          hintText: 'Alamat Email (Username)'
                        ),
                        const SizedBox(height: 20),
                        // Input Password
                        _buildInputField(
                          controller: _passwordController, 
                          icon: Icons.lock_outline, 
                          hintText: 'Password', 
                          isObscure: _obscurePassword, 
                          onToggleObscure: () {
                            setState(() { _obscurePassword = !_obscurePassword; });
                          }
                        ),
                        const SizedBox(height: 30),
                        // Button Login
                        ElevatedButton(
                          onPressed: _login,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: darkBrown, 
                            foregroundColor: Colors.white, 
                            minimumSize: const Size(double.infinity, 55),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          ),
                          child: const Text('Masuk', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        ),
                        const SizedBox(height: 25),
                        // Register Link
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text('Belum punya akun? ', style: TextStyle(color: Colors.grey.shade700)),
                            GestureDetector(
                              onTap: () {
                                Navigator.push(context, MaterialPageRoute(builder: (context) => const RegisterPage()));
                              },
                              child: Text('Daftar di sini', style: TextStyle(fontWeight: FontWeight.bold, color: darkBrown)),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInputField({required TextEditingController controller, required IconData icon, required String hintText, bool isObscure = false, VoidCallback? onToggleObscure}) {
    return TextField(
      controller: controller,
      obscureText: isObscure,
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: primaryBrown),
        suffixIcon: onToggleObscure != null ? IconButton(icon: Icon(isObscure ? Icons.visibility_off : Icons.visibility, color: Colors.grey), onPressed: onToggleObscure) : null,
        hintText: hintText,
        filled: true,
        fillColor: const Color(0xFFFAFAFA),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide(color: Colors.grey.shade200)),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide(color: primaryBrown, width: 2)),
      ),
    );
  }
}
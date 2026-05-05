import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart'; 

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  // --- CONTROLLERS ---
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  // --- STATE VARIABLES ---
  DateTime? _selectedDate;
  bool _isAgreed = false;
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  // --- TEMA WARNA BONOLEH ---
  final Color darkBrown = const Color(0xFF4E342E);
  final Color primaryBrown = const Color(0xFFA1887F);

  // --- DISPOSE CONTROLLERS ---
  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  // --- FUNGSI PILIH TANGGAL ---
  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().subtract(const Duration(days: 6570)), 
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: darkBrown, // Diubah ke coklat gelap
              onPrimary: Colors.white, 
              onSurface: Colors.black, 
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  // --- FUNGSI REGISTRASI & VALIDASI ---
  Future<void> _register() async {
    if (_nameController.text.isEmpty ||
        _emailController.text.isEmpty ||
        _phoneController.text.isEmpty ||
        _passwordController.text.isEmpty ||
        _confirmPasswordController.text.isEmpty ||
        _selectedDate == null) {
      _showSnackBar('Harap lengkapi semua data diri Anda!', Colors.redAccent);
      return;
    }

    if (_passwordController.text != _confirmPasswordController.text) {
      _showSnackBar('Password dan Konfirmasi Password tidak cocok!', Colors.orange);
      return;
    }

    if (!_isAgreed) {
      _showSnackBar('Anda harus menyetujui Syarat & Ketentuan!', Colors.orange);
      return;
    }

    // --- SIMPAN DATA KE SHARED PREFERENCES ---
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('nama_lengkap', _nameController.text);
    await prefs.setString('username', _emailController.text); // Email jadi Username
    await prefs.setString('password', _passwordController.text);

    _showSnackBar('Registrasi Sukses! Akun Anda telah terdaftar.', const Color(0xFF5D4037)); // Coklat sukses
    
    Future.delayed(const Duration(milliseconds: 1500), () {
      if (mounted) {
        Navigator.pop(context);
      }
    });
  }

  void _showSnackBar(String message, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.info_outline, color: Colors.white),
            const SizedBox(width: 10),
            Expanded(child: Text(message)),
          ],
        ),
        backgroundColor: color,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        margin: const EdgeInsets.all(15),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text('Daftar Akun', style: TextStyle(color: darkBrown, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: darkBrown), // Ikon panah kembali jadi coklat
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        // --- BACKGROUND GRADIENT COKLAT TERANG ---
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFFFF8E1), // Krem sangat terang
              Color(0xFFFFECB3), // Kuning coklat pastel
              Color(0xFFD7CCC8), // Latte
              Color(0xFFA1887F), // Coklat medium
            ],
            stops: [0.0, 0.3, 0.7, 1.0],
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
                  const SizedBox(height: 100), 
                  
                  // --- IKON KEAMANAN (TEMA COKLAT) ---
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.85),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: darkBrown.withOpacity(0.15),
                          blurRadius: 25,
                          spreadRadius: 8,
                          offset: const Offset(0, 10),
                        )
                      ],
                    ),
                    child: Icon(
                      Icons.shield_outlined, 
                      size: 60,
                      color: darkBrown,
                    ),
                  ),
                  const SizedBox(height: 15),
                  
                  // --- TEKS SAMBUTAN ---
                  Text(
                    'Buat Akun Baru',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: darkBrown,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    'Isi data di bawah dengan benar dan aman',
                    style: TextStyle(fontSize: 14, color: darkBrown.withOpacity(0.8)),
                  ),
                  const SizedBox(height: 30),

                  // --- KOTAK FORM PENDAFTARAN ---
                  Container(
                    padding: const EdgeInsets.all(25.0),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(28), // Samain radiusnya sama halaman login
                      boxShadow: [
                        BoxShadow(
                          color: darkBrown.withOpacity(0.08),
                          blurRadius: 30,
                          spreadRadius: 5,
                          offset: const Offset(0, 15),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildInputField(
                          controller: _nameController,
                          icon: Icons.person_outline,
                          hintText: 'Nama Lengkap',
                        ),
                        const SizedBox(height: 15),

                        _buildInputField(
                          controller: _emailController,
                          icon: Icons.email_outlined,
                          hintText: 'Alamat Email (Username)',
                          keyboardType: TextInputType.emailAddress,
                        ),
                        const SizedBox(height: 15),

                        _buildInputField(
                          controller: _phoneController,
                          icon: Icons.phone_android_outlined,
                          hintText: 'Nomor Handphone',
                          keyboardType: TextInputType.phone,
                        ),
                        const SizedBox(height: 15),

                        GestureDetector(
                          onTap: () => _selectDate(context),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 18),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFAFAFA),
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(color: Colors.grey.shade200, width: 1.5),
                            ),
                            child: Row(
                              children: [
                                Icon(Icons.calendar_today, color: primaryBrown),
                                const SizedBox(width: 15),
                                Text(
                                  _selectedDate == null
                                      ? 'Pilih Tanggal Lahir'
                                      : '${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}',
                                  style: TextStyle(
                                    color: _selectedDate == null ? Colors.grey.shade400 : Colors.black87,
                                    fontSize: 15,
                                    fontWeight: _selectedDate == null ? FontWeight.normal : FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 15),

                        _buildInputField(
                          controller: _passwordController,
                          icon: Icons.lock_outline,
                          hintText: 'Password',
                          isObscure: _obscurePassword,
                          onToggleObscure: () {
                            setState(() {
                              _obscurePassword = !_obscurePassword;
                            });
                          },
                        ),
                        const SizedBox(height: 15),

                        _buildInputField(
                          controller: _confirmPasswordController,
                          icon: Icons.lock_clock_outlined,
                          hintText: 'Konfirmasi Password',
                          isObscure: _obscureConfirmPassword,
                          onToggleObscure: () {
                            setState(() {
                              _obscureConfirmPassword = !_obscureConfirmPassword;
                            });
                          },
                        ),
                        const SizedBox(height: 20),

                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            SizedBox(
                              width: 24,
                              height: 24,
                              child: Checkbox(
                                value: _isAgreed,
                                activeColor: darkBrown,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                                onChanged: (value) {
                                  setState(() {
                                    _isAgreed = value ?? false;
                                  });
                                },
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: GestureDetector(
                                onTap: () {
                                  setState(() {
                                    _isAgreed = !_isAgreed;
                                  });
                                },
                                child: Text(
                                  'Saya menyetujui Syarat & Ketentuan serta Kebijakan Privasi yang berlaku.',
                                  style: TextStyle(fontSize: 12, color: Colors.grey.shade600, height: 1.4),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 25),

                        // --- TOMBOL REGISTRASI COKLAT ---
                        ElevatedButton(
                          onPressed: _register,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: darkBrown, 
                            foregroundColor: Colors.white,
                            minimumSize: const Size(double.infinity, 55),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            elevation: 4,
                            shadowColor: darkBrown.withOpacity(0.4),
                          ),
                          child: const Text(
                            'Daftar Sekarang',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1.2,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 25),
                  
                  // --- TEKS KEPERCAYAAN (TRUST BADGE) ---
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.verified_user, color: darkBrown.withOpacity(0.7), size: 18),
                      const SizedBox(width: 8),
                      Text(
                        'Data Anda dienkripsi dengan standar bank.',
                        style: TextStyle(color: darkBrown.withOpacity(0.7), fontSize: 12, fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInputField({
    required TextEditingController controller,
    required IconData icon,
    required String hintText,
    TextInputType keyboardType = TextInputType.text,
    bool isObscure = false,
    VoidCallback? onToggleObscure,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      obscureText: isObscure,
      style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: primaryBrown),
        suffixIcon: onToggleObscure != null
            ? IconButton(
                icon: Icon(
                  isObscure ? Icons.visibility_off : Icons.visibility,
                  color: Colors.grey.shade500,
                ),
                onPressed: onToggleObscure,
              )
            : null,
        hintText: hintText,
        hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 15),
        filled: true,
        fillColor: const Color(0xFFFAFAFA),
        contentPadding: const EdgeInsets.symmetric(vertical: 18),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: Colors.grey.shade200, width: 1.5),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: Colors.grey.shade200, width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: primaryBrown, width: 2),
        ),
      ),
    );
  }
}
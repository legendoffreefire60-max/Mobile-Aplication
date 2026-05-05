import 'package:flutter/material.dart';
import 'main.dart'; // Dibutuhkan untuk memanggil LoginPage saat Logout
import 'menu.dart'; // Pastikan file menu.dart sudah terhubung untuk navigasi bawah

class ProfilPage extends StatefulWidget {
  const ProfilPage({super.key});

  @override
  State<ProfilPage> createState() => _ProfilPageState();
}

class _ProfilPageState extends State<ProfilPage> {
  // State untuk fitur toggle (switch) di menu pengaturan
  bool _isBiometricEnabled = true;
  bool _isNotificationEnabled = true;

  // --- Wana Tema Cokelat (Earth Tone) ---
  final Color primaryBrown = const Color(0xFF7E4A28);
  final Color lightBrown = const Color(0xFFA1887F);
  final Color creamColor = const Color(0xFFFCEFE3);
  final Color backgroundGrey = const Color(0xFFF8F8F8);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundGrey,
      // Menghilangkan AppBar standar agar header bisa full dan lebih dinamis
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            // --- HEADER PROFIL (OVERLAPPING DESIGN) ---
            Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.center,
              children: [
                // Background Gradient Cokelat
                Container(
                  height: 260,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [lightBrown, primaryBrown],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(40),
                      bottomRight: Radius.circular(40),
                    ),
                  ),
                ),
                
                // Judul di tengah atas
                const Positioned(
                  top: 50,
                  child: Text(
                    'Profil Saya',
                    style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold, letterSpacing: 0.5),
                  ),
                ),

                // Info Utama (Foto, Nama, Bio)
                Positioned(
                  top: 90,
                  child: Column(
                    children: [
                      // Foto Profil dengan Badge Verifikasi
                      Stack(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(4),
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                            child: CircleAvatar(
                              radius: 45,
                              backgroundColor: creamColor,
                              child: Icon(Icons.person, size: 55, color: primaryBrown),
                            ),
                          ),
                          Positioned(
                            bottom: 0,
                            right: 0,
                            child: Container(
                              padding: const EdgeInsets.all(3),
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(Icons.verified, color: Colors.amber, size: 24), // Badge gold/amber
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Arya Putra Wijaya',
                        style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Member Platinum',
                        style: TextStyle(color: creamColor, fontSize: 14, fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 20),

            // --- KARTU STATISTIK (QUICK STATS) ---
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 15, offset: const Offset(0, 5))
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildStatItem(icon: Icons.star_rounded, value: 'Platinum', label: 'Status', color: Colors.amber.shade600),
                    Container(height: 40, width: 1, color: Colors.grey[200]), // Garis pemisah
                    _buildStatItem(icon: Icons.monetization_on, value: '2.450', label: 'Poin', color: const Color(0xFF8D6E63)),
                    Container(height: 40, width: 1, color: Colors.grey[200]), // Garis pemisah
                    _buildStatItem(icon: Icons.shopping_bag, value: '48', label: 'Pesanan', color: primaryBrown),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 25),

            // --- BAGIAN 1: PENGATURAN AKUN ---
            _buildSectionTitle('Pengaturan Akun'),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  _buildProfileMenu(
                    icon: Icons.person_outline, 
                    title: 'Edit Informasi Personal', 
                    subtitle: 'e42240296@student.polije.ac.id',
                    color: primaryBrown
                  ),
                  _buildProfileMenu(
                    icon: Icons.location_on_outlined, 
                    title: 'Daftar Alamat Tersimpan', 
                    color: primaryBrown
                  ),
                ],
              ),
            ),

            const SizedBox(height: 15),

            // --- BAGIAN 2: KEAMANAN & PRIVASI ---
            _buildSectionTitle('Keamanan & Privasi'),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  _buildProfileMenu(
                    icon: Icons.lock_outline, 
                    title: 'Ubah Password & PIN', 
                    color: const Color(0xFF8D6E63) // Cokelat keabuan
                  ),
                  _buildProfileMenu(
                    icon: Icons.fingerprint, 
                    title: 'Login Biometrik', 
                    subtitle: 'Gunakan sidik jari untuk masuk',
                    color: const Color(0xFF8D6E63),
                    trailing: Switch(
                      value: _isBiometricEnabled,
                      activeColor: primaryBrown,
                      activeTrackColor: creamColor,
                      onChanged: (val) {
                        setState(() {
                          _isBiometricEnabled = val;
                        });
                      },
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 15),

            // --- BAGIAN 3: LAINNYA ---
            _buildSectionTitle('Lainnya'),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  _buildProfileMenu(
                    icon: Icons.notifications_active_outlined, 
                    title: 'Notifikasi Aplikasi', 
                    color: const Color(0xFFA1887F),
                    trailing: Switch(
                      value: _isNotificationEnabled,
                      activeColor: primaryBrown,
                      activeTrackColor: creamColor,
                      onChanged: (val) {
                        setState(() {
                          _isNotificationEnabled = val;
                        });
                      },
                    ),
                  ),
                  _buildProfileMenu(
                    icon: Icons.help_outline, 
                    title: 'Pusat Bantuan & CS', 
                    color: const Color(0xFFA1887F)
                  ),
                  _buildProfileMenu(
                    icon: Icons.info_outline, 
                    title: 'Syarat & Ketentuan', 
                    color: Colors.grey[600]!
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 25),

            // --- TOMBOL LOGOUT ---
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: ElevatedButton.icon(
                onPressed: () {
                  _showLogoutDialog(context);
                },
                icon: const Icon(Icons.logout),
                label: const Text('Keluar dari Akun', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 55),
                  backgroundColor: const Color(0xFFFFF0F0), // Merah sangat muda/pastel
                  foregroundColor: Colors.red.shade700, // Teks merah
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: BorderSide(color: Colors.red.shade200, width: 1.5),
                  ),
                ),
              ),
            ),
            
            const SizedBox(height: 30), 
            const Text('Aplikasi BONOLEH v1.0.0', style: TextStyle(color: Colors.grey, fontSize: 12, fontWeight: FontWeight.w500)),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  // --- WIDGET HELPER ---

  // 1. Judul Kategori
  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 25, right: 25, bottom: 12),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          title,
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.black87),
        ),
      ),
    );
  }

  // 2. Item Menu Profil
  Widget _buildProfileMenu({
    required IconData icon, 
    required String title, 
    String? subtitle,
    required Color color,
    Widget? trailing, 
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02), 
            blurRadius: 10, 
            offset: const Offset(0, 4)
          )
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: color.withOpacity(0.12), 
            borderRadius: BorderRadius.circular(12)
          ),
          child: Icon(icon, color: color, size: 24),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15, color: Colors.black87)),
        subtitle: subtitle != null ? Text(subtitle, style: TextStyle(fontSize: 12, color: Colors.grey.shade500)) : null,
        trailing: trailing ?? Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey.shade400),
        onTap: trailing == null ? () {} : null, 
      ),
    );
  }

  // 3. Item Statistik di bawah header
  Widget _buildStatItem({required IconData icon, required String value, required String label, required Color color}) {
    return Column(
      children: [
        Icon(icon, color: color, size: 30),
        const SizedBox(height: 6),
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.black87)),
        const SizedBox(height: 2),
        Text(label, style: TextStyle(fontSize: 12, color: Colors.grey.shade600, fontWeight: FontWeight.w500)),
      ],
    );
  }

  // 4. Pop-up Konfirmasi Logout
  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Row(
            children: [
              Icon(Icons.warning_amber_rounded, color: Colors.red.shade400),
              const SizedBox(width: 10),
              const Text('Konfirmasi Keluar', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            ],
          ),
          content: const Text('Apakah Anda yakin ingin keluar dari akun ini?', style: TextStyle(fontSize: 14)),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Batal', style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginPage()),
                  (Route<dynamic> route) => false,
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryBrown,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                elevation: 0,
              ),
              child: const Text('Ya, Keluar', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          ],
        );
      },
    );
  }
}
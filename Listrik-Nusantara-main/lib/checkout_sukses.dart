import 'package:flutter/material.dart';
import 'menu.dart'; // Buka komentar ini untuk menyambungkan ke file navigasi bawah kamu (MenuPage/Dashboard)
import 'checkout.dart'; // Buka komentar ini untuk menyambungkan ke halaman keranjang/checkout

class CheckoutSuksesPage extends StatefulWidget {
  final Map<String, dynamic> pesananData; // Diubah dari paketData menjadi pesananData
  final String metodePembayaran;

  const CheckoutSuksesPage({
    super.key,
    required this.pesananData,
    required this.metodePembayaran,
  });

  @override
  State<CheckoutSuksesPage> createState() => _CheckoutSuksesPageState();
}

class _CheckoutSuksesPageState extends State<CheckoutSuksesPage> {
  // Warna Tema BONOLEH
  final Color primaryBrown = const Color(0xFF7E4A28);
  final Color creamColor = const Color(0xFFFCEFE3);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(30.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),
              
              // --- ANIMASI POP-UP IKON SUKSES ---
              TweenAnimationBuilder(
                duration: const Duration(milliseconds: 800),
                tween: Tween<double>(begin: 0, end: 1),
                curve: Curves.elasticOut, // Efek memantul (bouncing)
                builder: (context, double value, child) {
                  return Transform.scale(
                    scale: value,
                    child: child,
                  );
                },
                child: Container(
                  padding: const EdgeInsets.all(25),
                  decoration: BoxDecoration(
                    color: creamColor,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.check_circle, color: primaryBrown, size: 100),
                ),
              ),
              
              const SizedBox(height: 30),
              
              // Teks Sukses
              Text(
                'Pesanan Berhasil!',
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: primaryBrown),
              ),
              const SizedBox(height: 15),
              
              // Deskripsi Rincian
              Text(
                'Terima kasih! Pesanan oleh-oleh kamu sedang diproses dan akan segera dikirimkan ke alamat tujuan.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 15, height: 1.5, color: Colors.grey.shade600),
              ),
              const SizedBox(height: 30),

              // Card Rincian Singkat
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFFF8F8F8),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: Column(
                  children: [
                    _buildRincianRow('Produk', widget.pesananData['nama_produk'] ?? 'Oleh-oleh'),
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 10),
                      child: Divider(height: 1),
                    ),
                    _buildRincianRow('Metode', widget.metodePembayaran),
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 10),
                      child: Divider(height: 1),
                    ),
                    _buildRincianRow('Total Bayar', 'Rp ${widget.pesananData['total_harga']}', isTotal: true),
                  ],
                ),
              ),
              
              const Spacer(),

              // Tombol Kembali ke Riwayat / Beranda
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryBrown,
                    elevation: 5,
                    shadowColor: primaryBrown.withOpacity(0.3),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  onPressed: () {
                    // Navigasi kembali ke halaman utama (Menu Utama yang ada tab riwayatnya)
                    // Hapus semua tumpukan halaman agar aplikasi tidak berat saat di-back
                    Navigator.of(context).popUntil((route) => route.isFirst);
                    
                    /* Jika kamu ingin langsung memanggil class MenuPage, gunakan kode ini:
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (context) => const MenuPage()),
                      (Route<dynamic> route) => false, 
                    );
                    */
                  },
                  child: const Text('Cek Riwayat Pesanan', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Widget helper untuk merapikan text di dalam card
  Widget _buildRincianRow(String title, String value, {bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: TextStyle(color: Colors.grey.shade600, fontSize: 14)),
        Expanded(
          child: Text(
            value, 
            textAlign: TextAlign.right,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontWeight: isTotal ? FontWeight.bold : FontWeight.w600, 
              fontSize: isTotal ? 18 : 14, 
              color: isTotal ? primaryBrown : Colors.black87
            ),
          ),
        ),
      ],
    );
  }
}
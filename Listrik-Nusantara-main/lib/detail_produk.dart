import 'package:flutter/material.dart';
import 'checkout.dart';
import 'chart.dart'; // Buka komentar ini untuk menyambungkan ke halaman keranjang/checkout

class DetailProdukPage extends StatelessWidget {
  final Map<String, dynamic> produkData; // Menerima data produk oleh-oleh

  const DetailProdukPage({super.key, required this.produkData});

  @override
  Widget build(BuildContext context) {
    // Warna Tema BONOLEH
    final Color primaryBrown = const Color(0xFF7E4A28);
    final Color lightBrown = const Color(0xFFA1887F);
    final Color backgroundGrey = const Color(0xFFF8F8F8);

    return Scaffold(
      backgroundColor: backgroundGrey, 
      appBar: AppBar(
        backgroundColor: primaryBrown,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text('Detail Produk', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // --- 1. HEADER GRADIENT & INFO UTAMA ---
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      height: 120,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [primaryBrown, lightBrown],
                        ),
                        borderRadius: const BorderRadius.only(
                          bottomLeft: Radius.circular(30),
                          bottomRight: Radius.circular(30),
                        ),
                      ),
                    ),
                    Positioned(
                      top: 20,
                      left: 20,
                      right: 20,
                      child: Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 15, offset: const Offset(0, 8))],
                        ),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(15),
                              decoration: const BoxDecoration(
                                color: Color(0xFFFCEFE3), // Cream pastel
                                shape: BoxShape.circle,
                              ),
                              // Mengambil icon dari data yang dilempar, atau default shopping_bag
                              child: Icon(produkData['icon'] ?? Icons.shopping_bag, color: primaryBrown, size: 35),
                            ),
                            const SizedBox(width: 20),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    produkData['nama_produk'] ?? 'Nama Produk', 
                                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    'Rp ${produkData['harga'] ?? 0}', 
                                    style: TextStyle(fontSize: 22, color: primaryBrown, fontWeight: FontWeight.bold),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                
                const SizedBox(height: 70), // Spasi untuk kompensasi container melayang

                // --- 2. HIGHLIGHT RATING & STOK ---
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: [
                      Expanded(child: _buildInfoCard(Icons.star_rounded, 'Penilaian', produkData['rating'] ?? '4.8/5.0', Colors.amber)),
                      const SizedBox(width: 15),
                      Expanded(child: _buildInfoCard(Icons.inventory_2_outlined, 'Stok Tersedia', produkData['stok'] ?? 'Tersedia', Colors.green)),
                    ],
                  ),
                ),

                const SizedBox(height: 25),

                // --- 3. DESKRIPSI & SYARAT PENGIRIMAN ---
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10, offset: const Offset(0, 5))],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.description_outlined, color: primaryBrown, size: 20),
                            const SizedBox(width: 10),
                            const Text('Deskripsi Produk', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                          ],
                        ),
                        const Padding(
                          padding: EdgeInsets.symmetric(vertical: 10),
                          child: Divider(),
                        ),
                        Text(
                          produkData['deskripsi'] ?? 'Deskripsi produk belum tersedia.', 
                          style: TextStyle(fontSize: 14, height: 1.6, color: Colors.grey.shade800),
                        ),
                        const SizedBox(height: 20),
                        const Text('Informasi Pengiriman:', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 8),
                        _buildBulletPoint('Dikemas aman menggunakan bubble wrap tebal.'),
                        _buildBulletPoint('Garansi retur jika barang basi/rusak di perjalanan.'),
                        _buildBulletPoint('Tahan hingga 7 hari di suhu ruang.'),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 100), // Spasi ekstra biar nggak ketutup tombol sticky
              ],
            ),
          ),

          // --- 4. TOMBOL BELI STICKY DI BAWAH ---
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 15, offset: const Offset(0, -5))],
                borderRadius: const BorderRadius.vertical(top: Radius.circular(25)),
              ),
              child: SafeArea(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Total Harga', style: TextStyle(color: Colors.grey, fontSize: 12)),
                        Text('Rp ${produkData['harga'] ?? 0}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20, color: Colors.black87)),
                      ],
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryBrown,
                        elevation: 5,
                        shadowColor: primaryBrown.withOpacity(0.4),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                      ),
                      onPressed: () {
                        // Passing data langsung ke halaman CheckoutPage
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => CheckoutPage(
                              // Konversi data untuk dilempar ke keranjang checkout
                              pesananData: {
                                'nama_produk': produkData['nama_produk'],
                                'harga': produkData['harga'],
                                'ongkir': 15000, // Simulasi ongkir
                                'alamat': 'Jl. Mastrip No. 164, Sumbersari, Jember', 
                              },
                            ),
                          ),
                        );
                      },
                      child: Row(
                        children: const [
                          Text('Beli Sekarang', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.white)),
                          SizedBox(width: 8),
                          Icon(Icons.arrow_forward, size: 18, color: Colors.white),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Widget helper untuk bikin kotak highlight Rating/Stok
  Widget _buildInfoCard(IconData icon, String title, String value, MaterialColor color) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10, offset: const Offset(0, 5))],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: color.shade50, borderRadius: BorderRadius.circular(10)),
            child: Icon(icon, color: color.shade600, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyle(color: Colors.grey.shade500, fontSize: 11)),
                const SizedBox(height: 2),
                Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.black87)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Widget helper untuk bikin list bullet point S&K
  Widget _buildBulletPoint(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('• ', style: TextStyle(fontSize: 16, color: Colors.grey.shade600)),
          Expanded(
            child: Text(text, style: TextStyle(fontSize: 13, height: 1.4, color: Colors.grey.shade600)),
          ),
        ],
      ),
    );
  }
}
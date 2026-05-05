import 'package:flutter/material.dart';
import 'checkout.dart'; 
import 'detail_produk.dart'; 

// KITA UBAH NAMA CLASS MENJADI ChartPage SESUAI DENGAN YANG DIPANGGIL DI menu.dart
class ChartPage extends StatelessWidget {
  const ChartPage({super.key});

  // Warna Utama Tema Coklat (Senada dengan Dashboard BONOLEH)
  final Color primaryBrown = const Color(0xFF7E4A28);
  final Color lightBrown = const Color(0xFFA1887F);
  final Color creamColor = const Color(0xFFFCEFE3);

  // Fungsi untuk menampilkan Pop-Up Sukses
  void _showSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          elevation: 0,
          backgroundColor: Colors.transparent,
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: const [
                BoxShadow(color: Colors.black26, blurRadius: 10.0, offset: Offset(0.0, 10.0)),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.check_circle, color: primaryBrown, size: 80),
                const SizedBox(height: 20),
                Text(
                  'Masuk Keranjang!',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: primaryBrown),
                ),
                const SizedBox(height: 15),
                const Text(
                  'Produk berhasil ditambahkan ke keranjang belanja Anda.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 14, color: Colors.black87),
                ),
                const SizedBox(height: 25),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryBrown,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text(
                      'Lanjut Belanja',
                      style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    // Data Kategori Produk Oleh-oleh
    final List<Map<String, dynamic>> kategoriUtama = [
      {'icon': Icons.bakery_dining, 'title': 'Tape Manis Bondowoso', 'color': primaryBrown, 'isPromo': true},
      {'icon': Icons.local_cafe, 'title': 'Kopi Khas Ijen', 'color': lightBrown, 'isPromo': false},
      {'icon': Icons.cookie, 'title': 'Suwar-Suwir', 'color': const Color(0xFFD84315), 'isPromo': true},
      {'icon': Icons.handshake, 'title': 'Cor Kuningan', 'color': const Color(0xFF5D4037), 'isPromo': false},
    ];

    final List<Map<String, dynamic>> kategoriLainnya = [
      {'icon': Icons.checkroom, 'title': 'Pakaian & Batik', 'color': const Color(0xFF8D6E63), 'isPromo': false},
      {'icon': Icons.card_giftcard, 'title': 'Paket Hampers', 'color': const Color(0xFFBCAAA4), 'isPromo': true},
      {'icon': Icons.eco, 'title': 'Bumbu Tradisional', 'color': const Color(0xFF689F38), 'isPromo': false},
      {'icon': Icons.more_horiz, 'title': 'Lainnya', 'color': Colors.grey[700], 'isPromo': false},
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text('Katalog Oleh-oleh', style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
        actions: [
          // --- TOMBOL KERANJANG DI POJOK KANAN ATAS ---
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart_outlined, color: Colors.black87, size: 28),
                onPressed: () {
                  // Navigasi dummy ke Halaman Checkout langsung saat keranjang ditekan
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const CheckoutPage(
                        pesananData: {
                          'nama_produk': 'Keranjang Belanja (2 Item)',
                          'harga': 150000,
                          'ongkir': 15000,
                          'alamat': 'Jl. Mastrip No. 164, Sumbersari, Jember',
                        },
                      ),
                    ),
                  );
                },
              ),
              // Badge merah untuk notifikasi isi keranjang
              Positioned(
                top: 8,
                right: 8,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                  child: const Text(
                    '2', // Contoh jumlah barang
                    style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 10),
        ],
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- 1. SEARCH BAR ---
            Container(
              color: Colors.white,
              padding: const EdgeInsets.only(left: 20, right: 20, bottom: 20),
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Cari tape, kopi, atau kerajinan...',
                  hintStyle: TextStyle(color: Colors.grey[400], fontSize: 14),
                  prefixIcon: Icon(Icons.search, color: primaryBrown),
                  filled: true,
                  fillColor: creamColor,
                  contentPadding: const EdgeInsets.symmetric(vertical: 0),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // --- 2. BANNER PROMO ---
            SizedBox(
              height: 140,
              child: ListView(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 20),
                children: [
                  _buildPromoBanner(
                    color1: const Color(0xFFA1887F),
                    color2: const Color(0xFF7E4A28),
                    title: 'Diskon Tape Manis!',
                    subtitle: 'Beli 3 Kotak Gratis 1.\nKhusus hari ini.',
                    icon: Icons.inventory_2, // Ikon kardus oleh-oleh
                  ),
                  const SizedBox(width: 15),
                  _buildPromoBanner(
                    color1: const Color(0xFFD7CCC8),
                    color2: const Color(0xFF8D6E63),
                    title: 'Promo Kopi Lokal',
                    subtitle: 'Kopi Arabica Ijen\nCashback s/d 20%',
                    icon: Icons.coffee_maker,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // --- 3. PAMFLET ENDORSEMENT ---
            _buildEndorsementBanner(),

            const SizedBox(height: 30),

            // --- 4. KATEGORI GRID ---
            _buildCategorySection(context, 'Kategori Utama', kategoriUtama),
            const SizedBox(height: 25),
            
            _buildCategorySection(context, 'Pilihan Lainnya', kategoriLainnya),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  // --- WIDGET HELPER ---

  // Pamflet Endorsement (Tema Coklat)
  Widget _buildEndorsementBanner() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [creamColor, Colors.white],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFD7CCC8), width: 1.5),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: const Offset(0, 5))
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              border: Border.all(color: primaryBrown, width: 2),
            ),
            child: const CircleAvatar(
              radius: 28,
              backgroundColor: Colors.brown,
              backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=32'), // Dummy image
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Text(
                      'Anggels, Wisatawan Asal Surabaya',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Colors.black87),
                    ),
                    const SizedBox(width: 5),
                    Icon(Icons.verified, color: primaryBrown, size: 15),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: List.generate(5, (index) => const Icon(Icons.star, color: Colors.amber, size: 14)),
                ),
                const SizedBox(height: 8),
                const Text(
                  '"Beli oleh-oleh lewat aplikasi ini praktis banget, pesanan langsung diantar ke hotel. Mantap! 👍"',
                  style: TextStyle(fontSize: 12, color: Colors.black54, fontStyle: FontStyle.italic, height: 1.4),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Banner Promo Horizontal
  Widget _buildPromoBanner({required Color color1, required Color color2, required String title, required String subtitle, required IconData icon}) {
    return Container(
      width: 280,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [color1, color2], begin: Alignment.topLeft, end: Alignment.bottomRight),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: color2.withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 5))
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
                const SizedBox(height: 5),
                Text(subtitle, style: const TextStyle(color: Colors.white70, fontSize: 12, height: 1.3)),
              ],
            ),
          ),
          Icon(icon, color: Colors.white.withOpacity(0.8), size: 60),
        ],
      ),
    );
  }

  // Bagian Grid Berdasarkan Kategori
  Widget _buildCategorySection(BuildContext context, String title, List<Map<String, dynamic>> items) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87),
          ),
          const SizedBox(height: 15),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              crossAxisSpacing: 10,
              mainAxisSpacing: 20,
              childAspectRatio: 0.75,
            ),
            itemCount: items.length,
            itemBuilder: (context, index) {
              final item = items[index];
              return _buildGridItem(context, item);
            },
          ),
        ],
      ),
    );
  }

  // Desain Tiap Kotak Layanan di dalam Grid
  Widget _buildGridItem(BuildContext context, Map<String, dynamic> item) {
    return GestureDetector(
      onTap: () {
        // --- LOGIKA MENYAMBUNGKAN KE HALAMAN DETAIL PRODUK ---
        Map<String, dynamic> dataProdukTerpilih = {
          'nama_produk': item['title'], 
          'harga': 45000, 
          'rating': '4.9/5.0',
          'stok': '120 Pcs',
          'icon': item['icon'],
          'deskripsi': 'Oleh-oleh khas kualitas premium. Diproses secara higienis menggunakan bahan pilihan terbaik yang menghasilkan rasa otentik dan bikin nagih. Cocok untuk buah tangan keluarga di rumah.',
        };

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailProdukPage(produkData: dataProdukTerpilih),
          ),
        );
      },
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                height: 60,
                width: 60,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: const Offset(0, 5)),
                  ],
                ),
                child: Center(
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: item['color'].withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(item['icon'], color: item['color'], size: 28),
                  ),
                ),
              ),
              if (item['isPromo'])
                Positioned(
                  top: -5,
                  right: -10,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: const Color(0xFFD84315), // Merah bata
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.white, width: 1.5),
                    ),
                    child: const Text(
                      'PROMO',
                      style: TextStyle(color: Colors.white, fontSize: 8, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            item['title'],
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: Colors.black87, height: 1.2),
          ),
        ],
      ),
    );
  }
}
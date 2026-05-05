import 'package:flutter/material.dart';

// Pastikan import ini sesuai dengan nama file kamu
import 'main.dart'; 
import 'produk.dart';
import 'history.dart'; 
import 'profil.dart'; 
import 'chart.dart'; 

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  _DashboardScreenState createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _currentIndex = 0;
  
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final TextEditingController _searchController = TextEditingController();

  final Color primaryBrown = const Color(0xFF7E4A28);
  final Color backgroundGrey = const Color(0xFFF8F8F8);

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // --- PERBAIKAN FITUR PENCARIAN ---
  void _performSearch(String query) {
    if (query.isNotEmpty) {
      FocusScope.of(context).unfocus(); // Tutup keyboard
      
      // Navigasi ke halaman hasil pencarian dummy
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => Scaffold(
            appBar: AppBar(
              title: Text('Hasil Pencarian: $query', style: const TextStyle(color: Colors.white, fontSize: 16)),
              backgroundColor: primaryBrown,
              iconTheme: const IconThemeData(color: Colors.white),
            ),
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.search_off, size: 80, color: Colors.grey.shade400),
                  const SizedBox(height: 16),
                  Text(
                    'Menampilkan hasil untuk "$query"...',
                    style: TextStyle(color: Colors.grey.shade600, fontSize: 16),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
      
      _searchController.clear(); // Bersihkan input setelah mencari
    }
  }

  Widget _buildDashboardHome() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildCustomHeader(),
          const SizedBox(height: 20),
          _buildSpecialOffers(), 
          const SizedBox(height: 20),
          _buildCategories(),
          const SizedBox(height: 20),
          _buildFeaturedProducts(),
          const SizedBox(height: 25),
          _buildTestimonials(), 
          const SizedBox(height: 30), 
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: backgroundGrey,
      drawer: _buildDrawer(),
      body: IndexedStack(
        index: _currentIndex,
        children: [
          _buildDashboardHome(), // Index 0: Home
          const ChartPage(),     // Index 1: Keranjang
          const RiwayatPage(),   // Index 2: Riwayat
          const ProfilPage(),    // Index 3: Profil
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index; 
          });
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: primaryBrown,
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        selectedFontSize: 11,
        unselectedFontSize: 10,
        elevation: 10,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart_outlined), label: 'Keranjang'),
          BottomNavigationBarItem(icon: Icon(Icons.receipt_long_outlined), label: 'Riwayat'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profil'),
        ],
      ),
    );
  }

  // --- PERBAIKAN DRAWER SINKRONISASI ---
  Widget _buildDrawer() {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          UserAccountsDrawerHeader(
            decoration: BoxDecoration(color: primaryBrown),
            accountName: const Text("Pengguna BONOLEH", style: TextStyle(fontWeight: FontWeight.bold)),
            accountEmail: const Text("user@bonoleh.com"),
            currentAccountPicture: const CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(Icons.person, color: Color(0xFF7E4A28), size: 40),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.local_offer_outlined), 
            title: const Text('Voucher Saya'), 
            onTap: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Halaman Voucher belum tersedia.')));
            }
          ),
          ListTile(
            leading: const Icon(Icons.favorite_border), 
            title: const Text('Wishlist'), 
            onTap: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Halaman Wishlist belum tersedia.')));
            }
          ),
          ListTile(
            leading: const Icon(Icons.help_outline), 
            title: const Text('Pusat Bantuan'), 
            onTap: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Mengarahkan ke WhatsApp CS...')));
            }
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red), 
            title: const Text('Keluar', style: TextStyle(color: Colors.red)), 
            onTap: () {
              Navigator.pop(context); // Tutup drawer dulu
              // Tampilkan dialog konfirmasi logout
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  title: const Text('Konfirmasi Logout'),
                  content: const Text('Apakah kamu yakin ingin keluar dari akun ini?'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text('Batal', style: TextStyle(color: Colors.grey.shade600)),
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                      onPressed: () {
                        Navigator.pop(context); // Tutup dialog
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Berhasil Logout')));
                        // TODO: Tambahkan fungsi navigasi ke halaman Login di sini nantinya
                      },
                      child: const Text('Keluar', style: TextStyle(color: Colors.white)),
                    ),
                  ],
                ),
              );
            }
          ),
        ],
      ),
    );
  }

  Widget _buildCustomHeader() {
    return Container(
      padding: const EdgeInsets.only(top: 50, left: 15, right: 20, bottom: 20),
      decoration: BoxDecoration(
        color: primaryBrown,
        borderRadius: const BorderRadius.only(bottomLeft: Radius.circular(24), bottomRight: Radius.circular(24)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.menu, color: Colors.white),
                    onPressed: () => _scaffoldKey.currentState?.openDrawer(),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Location', style: TextStyle(color: Colors.white70, fontSize: 12)),
                      Row(
                        children: const [
                          Icon(Icons.location_on, color: Colors.amber, size: 16),
                          SizedBox(width: 4),
                          Text('Bondowoso, IDN', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                          Icon(Icons.keyboard_arrow_down, color: Colors.white, size: 16),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
              Row(
                children: [
                  // --- PERBAIKAN TOMBOL KERANJANG ATAS ---
                  GestureDetector(
                    onTap: () {
                      // Pindah ke tab keranjang (Index 1)
                      setState(() {
                        _currentIndex = 1;
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), shape: BoxShape.circle),
                      child: const Icon(Icons.shopping_cart_outlined, color: Colors.white, size: 20),
                    ),
                  ),
                  const SizedBox(width: 10),
                  
                  // --- PERBAIKAN TOMBOL NOTIFIKASI ---
                  GestureDetector(
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Belum ada notifikasi baru hari ini.'),
                          duration: Duration(seconds: 2),
                        ),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), shape: BoxShape.circle),
                      child: const Icon(Icons.notifications_none, color: Colors.white, size: 20),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: Container(
                  height: 45,
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
                  child: TextField(
                    controller: _searchController,
                    textInputAction: TextInputAction.search,
                    onSubmitted: (value) => _performSearch(value),
                    decoration: InputDecoration(
                      hintText: 'Cari oleh-oleh...',
                      hintStyle: const TextStyle(color: Colors.grey),
                      prefixIcon: const Icon(Icons.search, color: Colors.grey),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(vertical: 12),
                      suffixIcon: IconButton(
                        icon: Icon(Icons.arrow_forward_ios, color: primaryBrown, size: 16),
                        onPressed: () => _performSearch(_searchController.text),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Container(
                height: 45, width: 45,
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
                child: const Icon(Icons.tune, color: Colors.black87),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSpecialOffers() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Promo Spesial', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              Text('Lihat Semua', style: TextStyle(color: primaryBrown, fontSize: 12, fontWeight: FontWeight.w600)),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity, 
            decoration: BoxDecoration(
              color: const Color(0xFFFCEFE3), 
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                Expanded(
                  flex: 3,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
                          child: const Text('Waktu Terbatas!', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          'Diskon Spesial\nHingga 40%',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, height: 1.2),
                        ),
                        const SizedBox(height: 12),
                        ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: primaryBrown,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                            minimumSize: const Size(100, 35),
                          ),
                          child: const Text('Beli Sekarang', style: TextStyle(fontSize: 11, color: Colors.white, fontWeight: FontWeight.bold)),
                        ),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: ClipRRect(
                    borderRadius: const BorderRadius.only(topRight: Radius.circular(20), bottomRight: Radius.circular(20)),
                    child: Image.network(
                      'https://images.unsplash.com/photo-1578985545062-69928b1d9587?auto=format&fit=crop&q=80&w=400',
                      height: 150, 
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildDot(true), _buildDot(false), _buildDot(false), _buildDot(false),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDot(bool isActive) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 3),
      height: 6,
      width: isActive ? 16 : 6,
      decoration: BoxDecoration(
        color: isActive ? primaryBrown : Colors.grey.shade300,
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }

  Widget _buildCategories() {
    List<Map<String, dynamic>> categories = [
      {'name': 'Tape Manis', 'icon': '🥖'}, 
      {'name': 'Kopi Khas', 'icon': '☕'},
      {'name': 'Camilan', 'icon': '🍘'},
      {'name': 'Kerajinan', 'icon': '🏺'},
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Kategori', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              Text('Lihat Semua', style: TextStyle(color: primaryBrown, fontSize: 12, fontWeight: FontWeight.w600)),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: categories.map((cat) {
              return Column(
                children: [
                  Container(
                    height: 60, width: 60,
                    decoration: const BoxDecoration(color: Color(0xFFFAF0E6), shape: BoxShape.circle),
                    child: Center(child: Text(cat['icon'], style: const TextStyle(fontSize: 24))),
                  ),
                  const SizedBox(height: 8),
                  Text(cat['name'], style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
                ],
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildFeaturedProducts() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Produk Pilihan', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              Text('Lihat Semua', style: TextStyle(color: primaryBrown, fontSize: 12, fontWeight: FontWeight.w600)),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: _buildProductCard('Tape Manis Super', '4.8', 'https://images.unsplash.com/photo-1578985545062-69928b1d9587?auto=format&fit=crop&q=80&w=300')),
              const SizedBox(width: 15),
              Expanded(child: _buildProductCard('Kopi Arabica', '4.9', 'https://images.unsplash.com/photo-1499636136210-6f4ee915583e?auto=format&fit=crop&q=80&w=300')),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildProductCard(String title, String rating, String imageUrl) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10, spreadRadius: 1)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.only(topLeft: Radius.circular(16), topRight: Radius.circular(16)),
                child: Image.network(imageUrl, height: 100, width: double.infinity, fit: BoxFit.cover),
              ),
              Positioned(
                top: 8, left: 8,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
                  child: Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 12),
                      const SizedBox(width: 2),
                      Text(rating, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          )
        ],
      ),
    );
  }

  Widget _buildTestimonials() {
    List<Map<String, String>> testimonials = [
      {
        'name': 'Bagus P.',
        'image': 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?auto=format&fit=crop&w=150&q=80',
        'review': 'Gila sih kualitas tape manisnya juara banget! Rasanya otentik, packaging super aman sampai tujuan. Bakal langganan terus.',
        'rating': '5.0'
      },
      {
        'name': 'Siti Hapsari',
        'image': 'https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&w=150&q=80',
        'review': 'Awalnya ragu beli kopi khas daerah sini, ternyata pas diseduh aromanya mantap pol. Pengiriman juga cepet banget.',
        'rating': '4.9'
      },
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Kata Mereka Tentang BONOLEH',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Column(
            children: testimonials.map((testi) {
              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.grey.shade200),
                  boxShadow: [
                    BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 8, spreadRadius: 1)
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 18,
                              backgroundImage: NetworkImage(testi['image']!),
                            ),
                            const SizedBox(width: 10),
                            Text(testi['name']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                          ],
                        ),
                        Row(
                          children: [
                            const Icon(Icons.star, color: Colors.amber, size: 16),
                            const SizedBox(width: 4),
                            Text(testi['rating']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      '"${testi['review']}"',
                      style: TextStyle(color: Colors.grey.shade700, fontSize: 13, fontStyle: FontStyle.italic, height: 1.4),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
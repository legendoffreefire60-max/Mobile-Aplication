import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'chart.dart'; 
import 'detail_produk.dart'; 
import 'menu.dart'; 

class CheckoutPage extends StatefulWidget {
  final Map<String, dynamic> pesananData;

  const CheckoutPage({super.key, required this.pesananData});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  String _metodePembayaran = 'Qris'; 
  final int _biayaLayanan = 2000; 
  
  // State untuk menyimpan jumlah produk (Default 1 atau ambil dari data pesanan sebelumnya)
  int _jumlahProduk = 1; 

  // Warna Tema BONOLEH
  final Color primaryBrown = const Color(0xFF7E4A28);
  final Color lightBrown = const Color(0xFFA1887F);
  final Color backgroundGrey = const Color(0xFFF8F8F8);

  final List<Map<String, dynamic>> _pilihanBayar = [
    {'id': 'Qris', 'nama': 'QRIS', 'desc': 'Bayar instan pakai aplikasi apapun', 'icon': Icons.qr_code_scanner, 'color': Colors.orange},
    {'id': 'E-Wallet', 'nama': 'ShopeePay / DANA', 'desc': 'Bayar cepat dan praktis', 'icon': Icons.account_balance_wallet, 'color': Colors.blue},
    {'id': 'VA', 'nama': 'Transfer Bank (VA)', 'desc': 'BCA, Mandiri, BNI, BRI', 'icon': Icons.account_balance, 'color': Colors.indigo},
    {'id': 'COD', 'nama': 'Bayar di Tempat (COD)', 'desc': 'Bayar tunai ke kurir', 'icon': Icons.local_shipping, 'color': Colors.teal},
  ];

  @override
  void initState() {
    super.initState();
    // Ambil inisial jumlah jika dikirim dari cart, jika tidak ada default ke 1
    _jumlahProduk = widget.pesananData['jumlah'] ?? 1;
  }

  // Dialog Sukses Pop-up
  void _showSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          child: Container(
            padding: const EdgeInsets.all(25),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.check_circle, color: Colors.green.shade600, size: 80),
                const SizedBox(height: 20),
                Text('Pesanan Berhasil!', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: primaryBrown)),
                const SizedBox(height: 10),
                const Text(
                  'Pesanan oleh-oleh Anda sedang diproses dan akan segera dikirim.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.black54, height: 1.4),
                ),
                const SizedBox(height: 25),
                ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).popUntil((route) => route.isFirst);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryBrown,
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Text('Kembali ke Beranda', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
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
    // --- KALKULASI DINAMIS ---
    int hargaProduk = widget.pesananData['harga'] ?? 0;
    int subtotalProduk = hargaProduk * _jumlahProduk; // Harga produk dikali jumlah
    int ongkosKirim = widget.pesananData['ongkir'] ?? 15000;
    int totalBayar = subtotalProduk + ongkosKirim + _biayaLayanan; // Total dinamis
    
    String namaProduk = widget.pesananData['nama_produk'] ?? 'Produk Oleh-oleh';
    String alamat = widget.pesananData['alamat'] ?? 'Alamat belum diatur';

    return Scaffold(
      backgroundColor: backgroundGrey, 
      appBar: AppBar(
        title: const Text('Checkout', style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold, fontSize: 18)),
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.black87),
        elevation: 0,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- 1. ALAMAT PENGIRIMAN ---
            Container(
              margin: const EdgeInsets.only(top: 10),
              padding: const EdgeInsets.all(20),
              color: Colors.white,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Alamat Pengiriman', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                      Text('Ubah', style: TextStyle(color: primaryBrown, fontWeight: FontWeight.bold, fontSize: 13)),
                    ],
                  ),
                  const SizedBox(height: 15),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.location_on, color: primaryBrown),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Arya Putra Wijaya | 081234567890', style: TextStyle(fontWeight: FontWeight.w600)),
                            const SizedBox(height: 4),
                            Text(alamat, style: TextStyle(color: Colors.grey.shade600, fontSize: 13, height: 1.4)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            // --- 2. RINGKASAN PESANAN ---
            Container(
              width: double.infinity,
              color: Colors.white,
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Pesanan Anda', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.black87)),
                  const SizedBox(height: 15),
                  Container(
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFCEFE3), 
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: lightBrown.withOpacity(0.3)),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                          child: Icon(Icons.shopping_bag, color: primaryBrown, size: 28),
                        ),
                        const SizedBox(width: 15),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(namaProduk, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Colors.black87)),
                              const SizedBox(height: 5),
                              Text('Rp $hargaProduk', style: TextStyle(color: primaryBrown, fontWeight: FontWeight.w600)),
                            ],
                          ),
                        ),
                        
                        // --- UI TOMBOL PLUS MINUS ---
                        Row(
                          children: [
                            GestureDetector(
                              onTap: () {
                                if (_jumlahProduk > 1) {
                                  setState(() {
                                    _jumlahProduk--;
                                  });
                                }
                              },
                              child: Container(
                                padding: const EdgeInsets.all(4),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  border: Border.all(color: Colors.grey.shade400),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: const Icon(Icons.remove, size: 18, color: Colors.black87),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 12),
                              child: Text(
                                '$_jumlahProduk',
                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  _jumlahProduk++;
                                });
                              },
                              child: Container(
                                padding: const EdgeInsets.all(4),
                                decoration: BoxDecoration(
                                  color: primaryBrown,
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: const Icon(Icons.add, size: 18, color: Colors.white),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 10),

            // --- 3. METODE PEMBAYARAN ---
            Container(
              width: double.infinity,
              color: Colors.white,
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Pilih Metode Pembayaran', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.black87)),
                  const SizedBox(height: 15),
                  ..._pilihanBayar.map((metode) => _buildPaymentOption(metode)).toList(),
                ],
              ),
            ),

            const SizedBox(height: 10),

            // --- 4. RINCIAN BIAYA ---
            Container(
              width: double.infinity,
              color: Colors.white,
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Rincian Pembayaran', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.black87)),
                  const SizedBox(height: 15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Subtotal Produk ($_jumlahProduk x)', style: TextStyle(color: Colors.grey.shade600)),
                      Text('Rp $subtotalProduk', style: const TextStyle(fontWeight: FontWeight.w600, color: Colors.black87)),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Ongkos Kirim', style: TextStyle(color: Colors.grey.shade600)),
                      Text('Rp $ongkosKirim', style: const TextStyle(fontWeight: FontWeight.w600, color: Colors.black87)),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Biaya Layanan', style: TextStyle(color: Colors.grey.shade600)),
                      Text('Rp $_biayaLayanan', style: const TextStyle(fontWeight: FontWeight.w600, color: Colors.black87)),
                    ],
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 15),
                    child: Divider(height: 1),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Total Pembayaran', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      Text('Rp $totalBayar', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: primaryBrown)),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 100), 
          ],
        ),
      ),

      // --- 5. TOMBOL BAYAR STICKY DI BAWAH ---
      bottomSheet: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, -5))],
        ),
        child: SafeArea(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Total Pembayaran', style: TextStyle(color: Colors.grey, fontSize: 12)),
                  Text('Rp $totalBayar', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20, color: primaryBrown)),
                ],
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryBrown,
                  elevation: 0,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                ),
                onPressed: () async {
                  final prefs = await SharedPreferences.getInstance();
                  
                  Map<String, dynamic> pesananBaru = {
                    'nama_produk': namaProduk,
                    'jumlah': _jumlahProduk, // Tambahan parameter jumlah untuk history
                    'total_harga': totalBayar,
                    'alamat': alamat,
                    'metode': _metodePembayaran,
                    'tanggal': '${DateTime.now().day} Apr 2026, ${DateTime.now().hour}:${DateTime.now().minute}',
                    'status': 'Diproses',
                    'order_id': 'ORD-55-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}'
                  };

                  List<String> riwayatLama = prefs.getStringList('data_transaksi') ?? [];
                  riwayatLama.add(jsonEncode(pesananBaru));
                  await prefs.setStringList('data_transaksi', riwayatLama);

                  if (context.mounted) {
                    _showSuccessDialog(context);
                  }
                },
                child: const Text('Buat Pesanan', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPaymentOption(Map<String, dynamic> metode) {
    bool isSelected = _metodePembayaran == metode['id'];

    return GestureDetector(
      onTap: () {
        setState(() {
          _metodePembayaran = metode['id'];
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFFCEFE3) : Colors.white, 
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: isSelected ? primaryBrown : Colors.grey.shade300,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(color: metode['color'].withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
              child: Icon(metode['icon'], color: metode['color']),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(metode['nama'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                  const SizedBox(height: 3),
                  Text(metode['desc'], style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),
                ],
              ),
            ),
            Icon(
              isSelected ? Icons.radio_button_checked : Icons.radio_button_off,
              color: isSelected ? primaryBrown : Colors.grey,
            ),
          ],
        ),
      ),
    );
  }
}
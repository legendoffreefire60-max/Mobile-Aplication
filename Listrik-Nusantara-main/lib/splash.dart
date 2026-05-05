import 'package:flutter/material.dart';
import 'dart:async';
import 'main.dart'; 

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  bool _isVisible = false;
  late AnimationController _animationController;
  late Animation<double> _floatAnimation;
  late Animation<double> _glowAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<double> _rotateAnimation;
  Timer? _timer;

  @override
  void initState() {
    super.initState();

    // --- SETUP ANIMASI BERGERAK (LEBIH DINAMIS) ---
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true); 

    // Animasi melayang (naik turun)
    _floatAnimation = Tween<double>(begin: -10.0, end: 10.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOutSine),
    );

    // Animasi efek cahaya membesar/mengecil (pulsing)
    _glowAnimation = Tween<double>(begin: 10.0, end: 35.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    // Animasi skala (membesar sedikit)
    _scaleAnimation = Tween<double>(begin: 0.95, end: 1.05).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    // Animasi rotasi (berayun sedikit ke kiri dan kanan)
    _rotateAnimation = Tween<double>(begin: -0.05, end: 0.05).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    // --- SETUP FADE IN ---
    Future.delayed(const Duration(milliseconds: 300), () {
      if (mounted) {
        setState(() {
          _isVisible = true;
        });
      }
    });

    // --- DURASI DIUBAH MENJADI 3 DETIK ---
    _timer = Timer(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          PageRouteBuilder(
            transitionDuration: const Duration(milliseconds: 800),
            pageBuilder: (_, __, ___) => const LoginPage(),
            transitionsBuilder: (_, animation, __, child) {
              return FadeTransition(opacity: animation, child: child);
            },
          ),
        );
      }
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Definisi warna coklat utama untuk teks dan ikon agar serasi
    const Color darkBrown = Color(0xFF4E342E);
    
    return Scaffold(
      body: Container(
        width: double.infinity,
        // --- BACKGROUND GRADIENT COKLAT TERANG (MODERN & HANGAT) ---
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFFFF8E1), // Krem sangat terang (Vanilla)
              Color(0xFFFFECB3), // Kuning coklat pastel
              Color(0xFFD7CCC8), // Coklat muda (Latte)
              Color(0xFFA1887F), // Coklat medium elegan
            ],
            stops: [0.0, 0.3, 0.7, 1.0], 
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Spacer(flex: 2),
            
            // --- LOGO BONOLEH BERGERAK (FLOATING, SCALING, ROTATING, GLOWING) ---
            AnimatedOpacity(
              opacity: _isVisible ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 800),
              child: AnimatedBuilder(
                animation: _animationController,
                builder: (context, child) {
                  return Transform.translate(
                    offset: Offset(0, _floatAnimation.value), 
                    child: Transform.scale(
                      scale: _scaleAnimation.value,
                      child: Transform.rotate(
                        angle: _rotateAnimation.value,
                        child: Container(
                          padding: const EdgeInsets.all(25),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.6), // Background logo putih transparan
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFF8D6E63).withOpacity(0.4), // Cahaya coklat berdenyut
                                blurRadius: _glowAnimation.value, 
                                spreadRadius: _glowAnimation.value / 3,
                              ),
                            ],
                          ),
                          // Menggunakan Ikon Tas Belanja/Kado yang cocok untuk Oleh-oleh
                          child: const Icon(
                            Icons.shopping_bag_rounded, 
                            size: 100,
                            color: darkBrown,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 40),
            
            // --- TEKS JUDUL "BONOLEH" ---
            AnimatedOpacity(
              opacity: _isVisible ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 1200),
              child: const Text(
                'BONOLEH',
                style: TextStyle(
                  fontSize: 42,
                  fontWeight: FontWeight.w900,
                  color: darkBrown,
                  letterSpacing: 3.0,
                  shadows: [
                    Shadow(
                      color: Colors.black12,
                      offset: Offset(0, 4),
                      blurRadius: 10,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
            
            // --- TEKS KEPANJANGAN / SLOGAN ---
            AnimatedOpacity(
              opacity: _isVisible ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 1600),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                decoration: BoxDecoration(
                  color: darkBrown.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: darkBrown.withOpacity(0.2)),
                ),
                child: const Text(
                  'Bondowoso Oleh-oleh',
                  style: TextStyle(
                    fontSize: 16,
                    color: darkBrown,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
            ),
            const Spacer(flex: 2),
            
            // --- LOADING INDICATOR MODERN ---
            AnimatedOpacity(
              opacity: _isVisible ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 2000),
              child: Column(
                children: [
                  const SizedBox(
                    width: 40,
                    height: 40,
                    child: CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(darkBrown),
                      backgroundColor: Colors.white54,
                      strokeWidth: 4.0,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Menyiapkan Oleh-oleh...',
                    style: TextStyle(
                      color: darkBrown.withOpacity(0.8),
                      fontSize: 14,
                      letterSpacing: 1.0,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 50),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
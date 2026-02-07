import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // 2 saniye bekle ve yönlendir
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        context.go('/home'); 
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Scaffold'ın arka plan rengini transparan yapıyoruz ki resim tam görünsün
      backgroundColor: Colors.transparent, 
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            // Senin yüklediğin tam ekran görsel
            image: AssetImage('assets/images/splash_logo.png'), 
            fit: BoxFit.cover, // Resmi ekrana yayar (Crop yaparak sığdırır)
          ),
        ),
        child: Column(
          // İçerikleri en alta itiyoruz
          mainAxisAlignment: MainAxisAlignment.end, 
          children: [
            // Yükleme İkonu
            const CircularProgressIndicator(
              color: Colors.white, // Mor zemin üzerinde beyaz güzel durur
            ),
            // En alttan biraz boşluk bırakalım ki ekrana yapışmasın
            const SizedBox(height: 60), 
          ],
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

const memorialNavy = Color(0xFF101827);
const memorialPanel = Color(0xFF1B2638);
const memorialGold = Color(0xFFD8B875);
const memorialText = Color(0xFFF5F1E8);

void main() {
  runApp(const MarcelaMemorialApp());
}

class MarcelaMemorialApp extends StatelessWidget {
  const MarcelaMemorialApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Colors.transparent,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
        ),
      ),

      builder: (context, child) {
        return Stack(
          fit: StackFit.expand,
          children: [
            Image.asset('assets/images/memorial_cover.png', fit: BoxFit.cover),

            // Escurece o fundo para facilitar a leitura.
            Container(color: const Color(0xCC07111F)),

            if (child != null) child,
          ],
        );
      },

      home: const SplashScreen(),
    );
  }
}


import 'dart:async';
import 'package:material_ui/material_ui.dart';
import 'onboarding_flow.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  static const Color darkGreen = Color(0xFF203F34);
  static const Color backgroundColor = Color(0xFFF7F7F3);

  Timer? splashTimer;

  @override
  void initState() {
    super.initState();

    splashTimer = Timer(const Duration(seconds: 2), () {
      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const OnboardingFlow(),
        ),
      );
    });
  }

  @override
  void dispose() {
    splashTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Logo icon
            Container(
              height: 100,
              width: 100,
              decoration: BoxDecoration(
                color: const Color(0xFFE4F1E8),
                borderRadius: BorderRadius.circular(28),
                border: Border.all(
                  color: const Color(0xFFD5E7DA),
                ),
              ),
              child: const Icon(
                Icons.inventory_2_outlined,
                color: darkGreen,
                size: 48,
              ),
            ),

            const SizedBox(height: 25),

            // Brand name
            const Text(
              'STOCKSENSE',
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.w700,
                letterSpacing: 3,
                color: darkGreen,
              ),
            ),

            const SizedBox(height: 10),

            // Tagline
            const Text(
              'Know Your Stock. Plan Smarter.',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: Color(0xFF777F78),
              ),
            ),

            const SizedBox(height: 45),

            // Loading indicator
            const SizedBox(
              height: 25,
              width: 25,
              child: CircularProgressIndicator(
                strokeWidth: 2.5,
                color: darkGreen,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

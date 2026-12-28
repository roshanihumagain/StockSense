
import 'package:material_ui/material_ui.dart';

class OnboardingPage3 extends StatelessWidget {
  final VoidCallback onGetStarted;

  const OnboardingPage3({
    super.key,
    required this.onGetStarted,
  });

  static const Color backgroundColor = Color(0xFFF7F7F3);
  static const Color primaryColor = Color(0xFF203F34);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 26),
          child: Column(
            children: [
              const Spacer(flex: 2),

              Container(
                height: 112,
                width: 112,
                decoration: BoxDecoration(
                  color: const Color(0xFFE4F1E8),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: const Color(0xFFD5E7DA),
                  ),
                ),
                child: const Icon(
                  Icons.qr_code_scanner,
                  size: 46,
                  color: primaryColor,
                ),
              ),

              const SizedBox(height: 36),

              const Text(
                'Scan & Order in Seconds',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF202A24),
                ),
              ),

              const SizedBox(height: 16),

              const Text(
                'Update stock on the floor and send purchase '
                'orders to your mills effortlessly.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  height: 1.7,
                  color: Color(0xFF777F78),
                ),
              ),

              const Spacer(flex: 3),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildIndicator(false),
                  const SizedBox(width: 8),
                  _buildIndicator(false),
                  const SizedBox(width: 8),
                  _buildIndicator(true),
                ],
              ),

              const SizedBox(height: 28),

              SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton(
                  onPressed: onGetStarted,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Get Started',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildIndicator(bool isActive) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      height: 7,
      width: isActive ? 28 : 7,
      decoration: BoxDecoration(
        color: isActive
            ? primaryColor
            : const Color(0xFFD5DDD7),
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }
}

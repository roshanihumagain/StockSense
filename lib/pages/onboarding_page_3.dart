
import 'package:material_ui/material_ui.dart';

class OnboardingPage3 extends StatelessWidget {
  final VoidCallback onGetStarted;

  const OnboardingPage3({
    super.key,
    required this.onGetStarted,
  });

  static const Color backgroundColor = Color(0xFFF5FAF6);
  static const Color primaryColor = Color(0xFF203D32);
  static const Color iconBackground = Color(0xFFE4F1E8);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              const Spacer(flex: 4),

              // QR Scan Icon
              Container(
                height: 74,
                width: 74,
                decoration: const BoxDecoration(
                  color: iconBackground,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.qr_code_scanner,
                  size: 30,
                  color: primaryColor,
                ),
              ),

              const SizedBox(height: 22),

              // Title
              const Text(
                'Scan & Order in Seconds',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),

              const SizedBox(height: 8),

              // Subtitle
              const Text(
                'Update stock on the floor and send purchase '
                'orders to your mills effortlessly.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 11,
                  height: 1.5,
                  color: Colors.black54,
                ),
              ),

              const Spacer(flex: 5),

              // Page Indicators
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildIndicator(false),
                  const SizedBox(width: 9),
                  _buildIndicator(false),
                  const SizedBox(width: 9),
                  _buildIndicator(true),
                ],
              ),

              const SizedBox(height: 38),

              // Get Started Button
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: onGetStarted,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                  child: const Text(
                    'Get Started',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 13),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildIndicator(bool isActive) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      width: isActive ? 27 : 7,
      height: 7,
      decoration: BoxDecoration(
        color: isActive
            ? primaryColor
            : Colors.black.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }
}

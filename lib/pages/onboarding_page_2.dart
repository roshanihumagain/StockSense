
import 'package:material_ui/material_ui.dart';

class OnboardingPage2 extends StatelessWidget {
  final VoidCallback onNext;
  final VoidCallback onSkip;

  const OnboardingPage2({
    super.key,
    required this.onNext,
    required this.onSkip,
  });

  static const Color primaryColor = Color(0xFF203D32);
  static const Color backgroundColor = Color(0xFFF7FAF7);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              // Skip Button
              Align(
                alignment: Alignment.topRight,
                child: TextButton(
                  onPressed: onSkip,
                  child: const Text(
                    'Skip',
                    style: TextStyle(
                      fontSize: 13,
                      color: Color(0xFF333333),
                    ),
                  ),
                ),
              ),

              const Spacer(flex: 3),

              // Inventory Icon
              Container(
                height: 76,
                width: 76,
                decoration: BoxDecoration(
                  color: const Color(0xFFF1F5F2),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: const Color(0xFFE6ECE7),
                    width: 0.7,
                  ),
                ),
                child: const Icon(
                  Icons.layers_outlined,
                  size: 27,
                  color: Color(0xFF263C32),
                ),
              ),

              const SizedBox(height: 27),

              // Title
              const Text(
                'Track Your Atelier Stock',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF171717),
                ),
              ),

              const SizedBox(height: 10),

              // Description
              const Text(
                'Keep tabs on every tool, fabric, and SKU across\n'
                'your showroom in real time.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  height: 1.5,
                  color: Color(0xFF777777),
                ),
              ),

              const Spacer(flex: 5),

              // Page Indicators
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildIndicator(true),
                  const SizedBox(width: 6),
                  _buildIndicator(false),
                  const SizedBox(width: 6),
                  _buildIndicator(false),
                ],
              ),

              const SizedBox(height: 25),

              // Next Button
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: onNext,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                  child: const Text(
                    'Next',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 18),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildIndicator(bool isActive) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      height: 6,
      width: isActive ? 27 : 6,
      decoration: BoxDecoration(
        color: isActive
            ? primaryColor
            : const Color(0xFFD5DDD7),
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }
}

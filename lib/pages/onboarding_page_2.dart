
import 'package:material_ui/material_ui.dart';

class OnboardingPage2 extends StatelessWidget {
  final VoidCallback onNext;
  final VoidCallback onSkip;

  const OnboardingPage2({
    super.key,
    required this.onNext,
    required this.onSkip,
  });

  static const Color primaryColor = Color(0xFF203F34);
  static const Color backgroundColor = Color(0xFFF7F7F3);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 26),
          child: Column(
            children: [
              Align(
                alignment: Alignment.topRight,
                child: TextButton(
                  onPressed: onSkip,
                  child: const Text(
                    'Skip',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.black54,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),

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
                  Icons.layers_outlined,
                  size: 46,
                  color: primaryColor,
                ),
              ),

              const SizedBox(height: 36),

              const Text(
                'Track Your Atelier Stock',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF202A24),
                ),
              ),

              const SizedBox(height: 16),

              const Text(
                'Keep tabs on every tool, fabric, and SKU '
                'across your showroom in real time.',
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
                  _buildIndicator(true),
                  const SizedBox(width: 8),
                  _buildIndicator(false),
                ],
              ),

              const SizedBox(height: 28),

              SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton(
                  onPressed: onNext,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Next',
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


import 'package:material_ui/material_ui.dart';
import 'onboarding_page_1.dart';
import 'onboarding_page_2.dart';
import 'onboarding_page_3.dart';
import 'login_page.dart';

class OnboardingFlow extends StatefulWidget {
  const OnboardingFlow({super.key});

  @override
  State<OnboardingFlow> createState() => _OnboardingFlowState();
}

class _OnboardingFlowState extends State<OnboardingFlow> {
  int currentPage = 1;

  void nextPage() {
    if (currentPage < 3) {
      setState(() {
        currentPage++;
      });
    } else {
      goToLogin();
    }
  }

  void skipOnboarding() {
    goToLogin();
  }

  void goToLogin() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const LoginPage(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    switch (currentPage) {
      case 1:
        return OnboardingPage(
          onNext: nextPage,
          onSkip: skipOnboarding,
        );

      case 2:
        return OnboardingPage2(
          onNext: nextPage,
          onSkip: skipOnboarding,
        );

      case 3:
        return OnboardingPage3(
          onGetStarted: goToLogin,
        );

      default:
        return const LoginPage();
    }
  }
}


import 'package:material_ui/material_ui.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final fullNameController = TextEditingController();
  final shopNameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  bool obscurePassword = true;
  bool obscureConfirmPassword = true;

  static const Color darkGreen = Color(0xFF203F34);
  static const Color backgroundColor = Color(0xFFF7F7F3);

  @override
  void dispose() {
    fullNameController.dispose();
    shopNameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  Widget buildTextField({
    required String label,
    required String hint,
    required TextEditingController controller,
    required IconData icon,
    bool isPassword = false,
    bool obscureText = false,
    VoidCallback? togglePassword,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: Color(0xFF303A33),
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          obscureText: obscureText,
          keyboardType: keyboardType,
          decoration: InputDecoration(
            hintText: hint,
            prefixIcon: Icon(icon, color: const Color(0xFF849087)),
            suffixIcon: isPassword
                ? IconButton(
                    onPressed: togglePassword,
                    icon: Icon(
                      obscureText
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      color: const Color(0xFF849087),
                    ),
                  )
                : null,
          ),
        ),
      ],
    );
  }

  void createAccount() {
    if (fullNameController.text.trim().isEmpty ||
        shopNameController.text.trim().isEmpty ||
        emailController.text.trim().isEmpty ||
        passwordController.text.isEmpty ||
        confirmPasswordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill in all fields')),
      );
    } else if (passwordController.text != confirmPasswordController.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Passwords do not match')),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Account details submitted!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: 26,
            vertical: 25,
          ),
          child: Column(
            children: [
              const SizedBox(height: 10),

              // Logo
              Container(
                height: 65,
                width: 65,
                decoration: BoxDecoration(
                  color: const Color(0xFFE4F1E8),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: const Icon(
                  Icons.inventory_2_outlined,
                  size: 34,
                  color: darkGreen,
                ),
              ),
              const SizedBox(height: 15),

              const Text(
                'STOCKSENSE',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 2,
                  color: darkGreen,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Know Your Stock. Plan Smarter.',
                style: TextStyle(
                  fontSize: 13,
                  color: Color(0xFF777F78),
                ),
              ),

              const SizedBox(height: 35),

              // Heading
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Create Your Account',
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF202A24),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Set up your shop profile to get started.',
                  style: TextStyle(
                    fontSize: 13,
                    color: Color(0xFF777F78),
                  ),
                ),
              ),

              const SizedBox(height: 27),

              // Full Name
              buildTextField(
                label: 'Full Name',
                hint: 'Enter your full name',
                controller: fullNameController,
                icon: Icons.person_outline,
              ),
              const SizedBox(height: 19),

              // Shop Name
              buildTextField(
                label: 'Shop Name',
                hint: 'Enter your shop name',
                controller: shopNameController,
                icon: Icons.store_outlined,
              ),
              const SizedBox(height: 19),

              // Email
              buildTextField(
                label: 'Email Address',
                hint: 'Enter your email',
                controller: emailController,
                icon: Icons.email_outlined,
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 19),

              // Password
              buildTextField(
                label: 'Password',
                hint: 'Create a password',
                controller: passwordController,
                icon: Icons.lock_outline,
                isPassword: true,
                obscureText: obscurePassword,
                togglePassword: () {
                  setState(() {
                    obscurePassword = !obscurePassword;
                  });
                },
              ),
              const SizedBox(height: 19),

              // Confirm Password
              buildTextField(
                label: 'Confirm Password',
                hint: 'Re-enter your password',
                controller: confirmPasswordController,
                icon: Icons.lock_outline,
                isPassword: true,
                obscureText: obscureConfirmPassword,
                togglePassword: () {
                  setState(() {
                    obscureConfirmPassword = !obscureConfirmPassword;
                  });
                },
              ),

              const SizedBox(height: 30),

              // Create Account Button
              SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton(
                  onPressed: createAccount,
                  child: const Text('Create Account'),
                ),
              ),

              const SizedBox(height: 25),

              // Sign In
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Already have an account? ',
                    style: TextStyle(
                      fontSize: 13,
                      color: Color(0xFF777F78),
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: const Text(
                      'Sign In',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: darkGreen,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

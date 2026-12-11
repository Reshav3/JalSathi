import 'package:flutter/material.dart';

import 'login_page.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController houseController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmController = TextEditingController();

  void signUp() {
    String name = nameController.text;
    String house = houseController.text;
    String phone = phoneController.text;
    String email = emailController.text;
    String password = passwordController.text;
    String confirm = confirmController.text;

    if (name.isEmpty ||
        house.isEmpty ||
        phone.isEmpty ||
        email.isEmpty ||
        password.isEmpty) {
      showMessage('Please fill in all fields');
    } else if (phone.length != 10) {
      showMessage('Phone number must be 10 digits');
    } else if (!email.endsWith('@gmail.com') || email.length < 11) {
      showMessage('Please enter a valid email (example: abc@gmail.com)');
    } else if (password.length < 6) {
      showMessage('Password must be at least 6 characters');
    } else if (!password.startsWith(RegExp(r'[A-Z]'))) {
      showMessage('Password must start with a capital letter');
    } else if (!password.contains(RegExp(r'[0-9]'))) {
      showMessage('Password must contain at least one number');
    } else if (!password.contains(RegExp(r'[!@#$%^&*]'))) {
      showMessage('Password must contain a symbol (! @ # \$ % ^ & *)');
    } else if (password != confirm) {
      showMessage('Passwords do not match');
    } else {
      showMessage('Account created! Please log in.');
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginPage()),
      );
    }
  }

  void showMessage(String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade300,
      appBar: AppBar(
        backgroundColor: Colors.indigo.shade900,
        foregroundColor: Colors.white,
        title: const Text('Sign Up'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Create Account',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.indigo.shade900,
              ),
            ),
            const SizedBox(height: 20),

            _buildLabel('Full Name'),
            _buildTextField(nameController, 'Ram Sharma', false),
            const SizedBox(height: 16),

            _buildLabel('House Number'),
            _buildTextField(houseController, 'Block A, Unit 204', false),
            const SizedBox(height: 16),

            _buildLabel('Phone Number'),
            _buildTextField(phoneController, '98XXXXXXXX', false),
            const SizedBox(height: 16),

            _buildLabel('Email'),
            _buildTextField(emailController, 'abc@gmail.com', false),
            const SizedBox(height: 16),

            _buildLabel('Password'),
            _buildTextField(passwordController, 'e.g. Water@123', true),
            const SizedBox(height: 16),

            _buildLabel('Confirm Password'),
            _buildTextField(confirmController, 'Re-enter password', true),
            const SizedBox(height: 30),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.indigo.shade900,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 50),
              ),
              onPressed: signUp,
              child: const Text(
                'Sign Up',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 10),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('Already have an account?'),
                TextButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const LoginPage(),
                      ),
                    );
                  },
                  child: const Text('Login'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(text, style: const TextStyle(fontWeight: FontWeight.bold)),
    );
  }

  Widget _buildTextField(
    TextEditingController controller,
    String hint,
    bool isPassword,
  ) {
    return TextField(
      controller: controller,
      obscureText: isPassword,
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}

import 'package:jal_sathi/pages/login_page.dart';
import 'package:material_ui/material_ui.dart';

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

  Color get navy => Colors.indigo.shade900;

  @override
  void dispose() {
    nameController.dispose();
    houseController.dispose();
    phoneController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmController.dispose();
    super.dispose();
  }

  void showMessage(String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  void signUp() {
    final String name = nameController.text;
    final String house = houseController.text;
    final String phone = phoneController.text;
    final String email = emailController.text;
    final String password = passwordController.text;
    final String confirm = confirmController.text;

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
    } else if (!password.startsWith(RegExp('[A-Z]'))) {
      showMessage('Password must start with a capital letter');
    } else if (!password.contains(RegExp('[0-9]'))) {
      showMessage('Password must contain at least one number');
    } else if (!password.contains(RegExp(r'[!@#$%^&*]'))) {
      showMessage('Password must contain a symbol (! @ # \$ % ^ & *)');
    } else if (password != confirm) {
      showMessage('Passwords do not match');
    } else {
      showMessage('Account created! Please log in.');
      Navigator.pushReplacement(
        context,
        MaterialPageRoute<void>(
          builder: (BuildContext context) => const LoginPage(),
        ),
      );
    }
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(text, style: const TextStyle(fontWeight: FontWeight.w600)),
    );
  }

  Widget _buildTextField(
    TextEditingController controller,
    String hint,
    IconData icon,
    bool isPassword,
  ) {
    return TextField(
      controller: controller,
      obscureText: isPassword,
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: Icon(icon, color: navy),
        filled: true,
        fillColor: Colors.white,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: navy, width: 2),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: <Widget>[
            Container(
              width: double.infinity,
              padding: const EdgeInsets.only(top: 60, bottom: 30, left: 24),
              decoration: BoxDecoration(
                color: navy,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(40),
                  bottomRight: Radius.circular(40),
                ),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Icon(Icons.person_add_alt_1, color: Colors.white, size: 40),
                  SizedBox(height: 10),
                  Text(
                    'Create Account',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    'Join JalSathi as a resident',
                    style: TextStyle(fontSize: 14, color: Colors.white70),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  _buildLabel('Full Name'),
                  _buildTextField(
                    nameController,
                    'Ram Sharma',
                    Icons.person_outline,
                    false,
                  ),
                  const SizedBox(height: 16),
                  _buildLabel('House Number'),
                  _buildTextField(
                    houseController,
                    'Block A, Unit 204',
                    Icons.home_outlined,
                    false,
                  ),
                  const SizedBox(height: 16),
                  _buildLabel('Phone Number'),
                  _buildTextField(
                    phoneController,
                    '98XXXXXXXX',
                    Icons.phone_android,
                    false,
                  ),
                  const SizedBox(height: 16),
                  _buildLabel('Email'),
                  _buildTextField(
                    emailController,
                    'abc@gmail.com',
                    Icons.email_outlined,
                    false,
                  ),
                  const SizedBox(height: 16),
                  _buildLabel('Password'),
                  _buildTextField(
                    passwordController,
                    'e.g. Water@123',
                    Icons.lock_outline,
                    true,
                  ),
                  const SizedBox(height: 16),
                  _buildLabel('Confirm Password'),
                  _buildTextField(
                    confirmController,
                    'Re-enter password',
                    Icons.lock_outline,
                    true,
                  ),
                  const SizedBox(height: 30),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: navy,
                      foregroundColor: Colors.white,
                      minimumSize: const Size(double.infinity, 55),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    onPressed: signUp,
                    child: const Text(
                      'Sign Up',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      const Text('Already have an account?'),
                      TextButton(
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute<void>(
                              builder: (BuildContext context) =>
                                  const LoginPage(),
                            ),
                          );
                        },
                        child: Text(
                          'Login',
                          style: TextStyle(
                            color: navy,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

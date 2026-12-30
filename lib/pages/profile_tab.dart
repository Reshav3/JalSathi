import 'package:jal_sathi/pages/login_page.dart';
import 'package:material_ui/material_ui.dart';

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key, required this.role});

  final String role;

  Color get navy => Colors.indigo.shade900;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: <Widget>[
          CircleAvatar(
            radius: 40,
            backgroundColor: navy,
            child: const Text(
              'R',
              style: TextStyle(color: Colors.white, fontSize: 28),
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Ram Sharma',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          Chip(label: Text(role)),
          const SizedBox(height: 20),
          _buildInfoTile(Icons.email_outlined, 'ram@gmail.com'),
          _buildInfoTile(Icons.phone_android, '9812345678'),
          _buildInfoTile(Icons.home_outlined, 'Block A, Unit 204'),
          _buildInfoTile(Icons.location_city_outlined, 'Ward Number: 10'),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute<void>(
                    builder: (BuildContext context) => const LoginPage(),
                  ),
                );
              },
              icon: const Icon(Icons.logout),
              label: const Text('Logout'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoTile(IconData icon, String text) {
    return Row(
      children: <Widget>[
        Icon(icon, color: navy),
        const SizedBox(width: 12),
        Expanded(child: Text(text)),
      ],
    );
  }
}

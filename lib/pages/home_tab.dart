import 'package:jal_sathi/pages/submit_complaint_page.dart';
import 'package:jal_sathi/widgets/app_inputs.dart';
import 'package:material_ui/material_ui.dart';

class HomeTab extends StatelessWidget {
  const HomeTab({required this.role, this.onTabSelected, super.key});

  final String role;
  final ValueChanged<int>? onTabSelected;

  static const List<_Notice> _notices = <_Notice>[
    _Notice(
      message: 'Tank cleaning for Block A on Sunday',
      date: 'Posted: 24 Nov 2026',
    ),
    _Notice(
      message: 'Complaint #CMP-1042 assigned to Ravi Kumar',
      date: 'Posted: 24 Nov 2026',
    ),
  ];

  Widget _buildSummaryRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: <Widget>[
          Flexible(
            child: Text(
              label,
              style: const TextStyle(fontSize: 12, color: Colors.black54),
            ),
          ),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuButton({
    required String label,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: SizedBox(
        width: double.infinity,
        child: OutlinedButton(
          style: OutlinedButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: navy,
            padding: const EdgeInsets.symmetric(vertical: 16),
            side: const BorderSide(color: Colors.black12),
          ),
          onPressed: onTap,
          child: Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.sizeOf(context).width;
    final double greetingSize = width < 360 ? 20 : 24;

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            AppHeader(title: '$role Dashboard', showLogout: true),
            const SizedBox(height: 20),
            Text(
              'Hello, Ram',
              style: TextStyle(
                fontSize: greetingSize,
                fontWeight: FontWeight.w700,
                color: navy,
              ),
            ),
            const Text(
              'Block A, Unit 204',
              style: TextStyle(fontSize: 12, color: Colors.black54),
            ),
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  const Text(
                    "Today's Summary",
                    style: TextStyle(fontWeight: FontWeight.w700, color: navy),
                  ),
                  const SizedBox(height: 8),
                  _buildSummaryRow(
                    'Water Status',
                    'Active (06:00 AM - 09:00 AM)',
                  ),
                  _buildSummaryRow('Next Supply', '05:30 PM - 08:30 PM'),
                  _buildSummaryRow('Open Complaints', '1'),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Menu',
              style: TextStyle(fontWeight: FontWeight.w700, color: navy),
            ),
            const SizedBox(height: 8),
            _buildMenuButton(
              label: 'View Water Schedule',
              onTap: () => onTabSelected?.call(1),
            ),
            _buildMenuButton(
              label: 'Submit a Complaint',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute<void>(
                    builder: (BuildContext context) =>
                        const SubmitComplaintPage(),
                  ),
                );
              },
            ),
            _buildMenuButton(
              label: 'Track My Complaints',
              onTap: () => onTabSelected?.call(2),
            ),
            const SizedBox(height: 12),
            const Text(
              'Notices',
              style: TextStyle(fontWeight: FontWeight.w700, color: navy),
            ),
            const SizedBox(height: 8),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _notices.length,
              itemBuilder: (BuildContext context, int index) {
                final _Notice notice = _notices[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        notice.message,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        notice.date,
                        style: const TextStyle(
                          fontSize: 11,
                          color: Colors.black54,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _Notice {
  const _Notice({required this.message, required this.date});

  final String message;
  final String date;
}

import 'package:jal_sathi/widgets/app_inputs.dart';
import 'package:material_ui/material_ui.dart';

class SubmitComplaintPage extends StatefulWidget {
  const SubmitComplaintPage({super.key});

  @override
  State<SubmitComplaintPage> createState() => _SubmitComplaintPageState();
}

class _SubmitComplaintPageState extends State<SubmitComplaintPage> {
  static const List<String> _categories = <String>[
    'Pipe Leakage',
    'Low Water Pressure',
    'No Water Supply',
    'Dirty or Cloudy Water',
  ];
  static const List<String> _urgencyLevels = <String>['Low', 'Normal', 'High'];

  final TextEditingController _descriptionController = TextEditingController();
  String _category = 'Pipe Leakage';
  String _urgency = 'Normal';

  @override
  void dispose() {
    _descriptionController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_descriptionController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please describe the issue.')),
      );
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Complaint submitted!')),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              TextButton.icon(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.arrow_back),
                label: const Text('Back'),
              ),
              const SizedBox(height: 8),
              const Center(
                child: Text(
                  'Submit Complaint',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: navy,
                  ),
                ),
              ),
              const AppLabel('House Number'),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.black38),
                ),
                child: const Text(
                  'Ward Number: 10',
                  textAlign: TextAlign.center,
                ),
              ),
              const AppLabel('Issue Category'),
              AppDropdown(
                value: _category,
                items: _categories,
                onChanged: (String value) {
                  setState(() => _category = value);
                },
              ),
              const AppLabel('Urgency Level'),
              AppDropdown(
                value: _urgency,
                items: _urgencyLevels,
                onChanged: (String value) {
                  setState(() => _urgency = value);
                },
              ),
              const AppLabel('Description'),
              TextField(
                controller: _descriptionController,
                maxLines: 6,
                decoration: InputDecoration(
                  hintText: 'Describe the water issue and exact location...',
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: navy,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  onPressed: _submit,
                  child: const Text('Submit Complaint'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

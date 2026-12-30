import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jal_sathi/view_model/complaints_bloc.dart';
import 'package:jal_sathi/view_model/complaints_event.dart';
import 'package:jal_sathi/view_model/complaints_state.dart';
import 'package:jal_sathi/widgets/app_inputs.dart';
import 'package:material_ui/material_ui.dart';

const String _allLabel = 'All Complaints (3)';
const List<String> _filterLabels = <String>[
  _allLabel,
  'In Progress',
  'Resolved',
];

String _labelFor(String filter) {
  return filter == 'All' ? _allLabel : filter;
}

String _valueFor(String label) {
  return label == _allLabel ? 'All' : label;
}

class ComplaintsTab extends StatelessWidget {
  const ComplaintsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ComplaintsBloc>(
      create: (_) => ComplaintsBloc(),
      child: const _ComplaintsView(),
    );
  }
}

class _ComplaintsView extends StatelessWidget {
  const _ComplaintsView();

  Widget _buildComplaintCard(Complaint complaint) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.black26),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            '#${complaint.id} • ${complaint.date}',
            style: const TextStyle(fontSize: 12, color: Colors.black54),
          ),
          const SizedBox(height: 6),
          Text(
            complaint.title,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 4),
          Text(
            'Status: ${complaint.status} (Assigned: ${complaint.assignedTo})',
            style: const TextStyle(fontSize: 12),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: BlocBuilder<ComplaintsBloc, ComplaintsState>(
        builder: (BuildContext context, ComplaintsState state) {
          final List<Complaint> complaints = state.visibleComplaints;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const Center(
                  child: Text(
                    'Complaint Tracking',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: navy,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                const AppLabel('Filter by Status'),
                AppDropdown(
                  value: _labelFor(state.filter),
                  items: _filterLabels,
                  onChanged: (String label) {
                    context.read<ComplaintsBloc>().add(
                      ComplaintsFilterChanged(_valueFor(label)),
                    );
                  },
                ),
                const SizedBox(height: 16),
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: complaints.length,
                  itemBuilder: (BuildContext context, int index) {
                    return _buildComplaintCard(complaints[index]);
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jal_sathi/view_model/schedule_bloc.dart';
import 'package:jal_sathi/view_model/schedule_event.dart';
import 'package:jal_sathi/view_model/schedule_state.dart';
import 'package:jal_sathi/widgets/app_inputs.dart';
import 'package:material_ui/material_ui.dart';

const List<String> _zones = <String>['Block A', 'Block B'];
const List<String> _days = <String>[
  'Monday',
  'Tuesday',
  'Wednesday (Today)',
  'Thursday',
  'Friday',
];

class _Slot {
  const _Slot({
    required this.title,
    required this.time,
    required this.status,
    required this.isActive,
  });

  final String title;
  final String time;
  final String status;
  final bool isActive;
}

const List<_Slot> _slots = <_Slot>[
  _Slot(
    title: 'Morning Supply',
    time: '06:00 AM - 09:00 AM',
    status: 'Active Now',
    isActive: true,
  ),
  _Slot(
    title: 'Afternoon Supply',
    time: '12:30 PM - 02:00 PM',
    status: 'Scheduled',
    isActive: false,
  ),
  _Slot(
    title: 'Evening Supply',
    time: '05:30 PM - 08:30 PM',
    status: 'Scheduled',
    isActive: false,
  ),
];

class ScheduleTab extends StatelessWidget {
  const ScheduleTab({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ScheduleBloc>(
      create: (_) => ScheduleBloc(),
      child: const _ScheduleView(),
    );
  }
}

class _ScheduleView extends StatelessWidget {
  const _ScheduleView();

  Widget _buildSlotCard(_Slot slot) {
    final Color statusColor = slot.isActive ? Colors.green : Colors.black54;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            slot.title,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 4),
          Text(
            slot.time,
            style: const TextStyle(color: Colors.black54),
          ),
          const SizedBox(height: 4),
          Text(
            'Status: ${slot.status}',
            style: TextStyle(color: statusColor, fontSize: 12),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: BlocBuilder<ScheduleBloc, ScheduleState>(
        builder: (BuildContext context, ScheduleState state) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const Center(
                  child: Text(
                    'Water Schedule',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: navy,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                const AppLabel('Select Block / Zone'),
                AppDropdown(
                  value: state.zone,
                  items: _zones,
                  onChanged: (String zone) {
                    context.read<ScheduleBloc>().add(ScheduleZoneChanged(zone));
                  },
                ),
                const AppLabel('Select Day'),
                AppDropdown(
                  value: state.day,
                  items: _days,
                  onChanged: (String day) {
                    context.read<ScheduleBloc>().add(ScheduleDayChanged(day));
                  },
                ),
                const SizedBox(height: 16),
                Text(
                  'Supply Timings (${state.zone})',
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    color: navy,
                  ),
                ),
                const SizedBox(height: 8),
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _slots.length,
                  itemBuilder: (BuildContext context, int index) {
                    return _buildSlotCard(_slots[index]);
                  },
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.indigo.shade50,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text(
                    'Note: Schedule is updated by the community water office. '
                    'Check back for maintenance changes.',
                    style: TextStyle(fontSize: 12),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

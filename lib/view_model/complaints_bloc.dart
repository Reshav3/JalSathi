import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jal_sathi/view_model/complaints_event.dart';
import 'package:jal_sathi/view_model/complaints_state.dart';

const List<Complaint> _initialComplaints = <Complaint>[
  Complaint(
    id: 'CMP-1042',
    date: '24 Nov 2026',
    title: 'Pipe Leakage - Kitchen Sink',
    status: 'In Progress',
    assignedTo: 'Ravi Kumar',
  ),
  Complaint(
    id: 'CMP-1031',
    date: '18 Nov 2026',
    title: 'Low Water Pressure - Morning',
    status: 'Resolved',
    assignedTo: 'Ravi Kumar',
  ),
  Complaint(
    id: 'CMP-1019',
    date: '09 Nov 2026',
    title: 'No Water Supply - Evening',
    status: 'Resolved',
    assignedTo: 'Meera Nair',
  ),
];

class ComplaintsBloc extends Bloc<ComplaintsEvent, ComplaintsState> {
  ComplaintsBloc()
    : super(const ComplaintsState(complaints: _initialComplaints)) {
    on<ComplaintsFilterChanged>(_onFilterChanged);
  }

  void _onFilterChanged(
    ComplaintsFilterChanged event,
    Emitter<ComplaintsState> emit,
  ) {
    emit(state.copyWith(filter: event.filter));
  }
}

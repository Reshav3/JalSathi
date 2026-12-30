class Complaint {
  const Complaint({
    required this.id,
    required this.date,
    required this.title,
    required this.status,
    required this.assignedTo,
  });

  final String id;
  final String date;
  final String title;
  final String status;
  final String assignedTo;
}

class ComplaintsState {
  const ComplaintsState({
    required this.complaints,
    this.filter = 'All',
  });

  final List<Complaint> complaints;
  final String filter;

  List<Complaint> get visibleComplaints {
    if (filter == 'All') {
      return complaints;
    }
    return complaints
        .where((Complaint complaint) => complaint.status == filter)
        .toList();
  }

  ComplaintsState copyWith({String? filter}) {
    return ComplaintsState(
      complaints: complaints,
      filter: filter ?? this.filter,
    );
  }
}

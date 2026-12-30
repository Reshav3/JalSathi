abstract class ComplaintsEvent {
  const ComplaintsEvent();
}

class ComplaintsFilterChanged extends ComplaintsEvent {
  const ComplaintsFilterChanged(this.filter);

  final String filter;
}

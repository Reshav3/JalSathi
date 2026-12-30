class ScheduleState {
  const ScheduleState({
    this.zone = 'Block A',
    this.day = 'Wednesday (Today)',
  });

  final String zone;
  final String day;

  ScheduleState copyWith({String? zone, String? day}) {
    return ScheduleState(
      zone: zone ?? this.zone,
      day: day ?? this.day,
    );
  }
}

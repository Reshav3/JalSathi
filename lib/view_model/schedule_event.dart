abstract class ScheduleEvent {
  const ScheduleEvent();
}

class ScheduleZoneChanged extends ScheduleEvent {
  const ScheduleZoneChanged(this.zone);

  final String zone;
}

class ScheduleDayChanged extends ScheduleEvent {
  const ScheduleDayChanged(this.day);

  final String day;
}

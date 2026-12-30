import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jal_sathi/view_model/schedule_event.dart';
import 'package:jal_sathi/view_model/schedule_state.dart';

class ScheduleBloc extends Bloc<ScheduleEvent, ScheduleState> {
  ScheduleBloc() : super(const ScheduleState()) {
    on<ScheduleZoneChanged>(_onZoneChanged);
    on<ScheduleDayChanged>(_onDayChanged);
  }

  void _onZoneChanged(ScheduleZoneChanged event, Emitter<ScheduleState> emit) {
    emit(state.copyWith(zone: event.zone));
  }

  void _onDayChanged(ScheduleDayChanged event, Emitter<ScheduleState> emit) {
    emit(state.copyWith(day: event.day));
  }
}

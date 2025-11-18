import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'notifications_count_state.dart';

class NotificationsCountCubit extends Cubit<NotificationsCountState> {
  NotificationsCountCubit() : super(NotificationsCountInitial());

  void incrementNotificationsCount() {
    int count = state.count;
    count++;
    emit(NotificationsCountUpdated(count: count));
  }

  void decrementNotificationsCount() {
    int count = state.count;
    count--;
    emit(NotificationsCountUpdated(count: count));
  }

  void resetNotificationsCount() {
    emit(NotificationsCountInitial());
  }
}

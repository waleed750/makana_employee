part of 'notifications_count_cubit.dart';

abstract class NotificationsCountState extends Equatable {
  const NotificationsCountState({this.count = 0});

  final int count;

  @override
  List<Object> get props => [count];
}

class NotificationsCountInitial extends NotificationsCountState {}

class NotificationsCountUpdated extends NotificationsCountState {
  const NotificationsCountUpdated({required super.count});
}

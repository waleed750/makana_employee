// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:equatable/equatable.dart';

enum DayOfWeek { sunday, monday, tuesday, wednesday, thursday, friday, saturday }

// ignore: must_be_immutable
class ShiftModel extends Equatable {
  final int id;
  final String name;
  final String start;
  final String end;
  final List<DayOfWeek> availableDays;
  List<DayOfWeek> selectedDays;
  bool isSelected = false;

  bool get selected => isSelected;

  set select(bool value) {
    isSelected = value;
  }

  ShiftModel({
    this.id = 0,
    this.name = '',
    this.start = '',
    this.end = '',
    this.isSelected = false,
    this.availableDays = const [],
    this.selectedDays = const [],
  });

  void updateSelectedDays(DayOfWeek day, {void Function()? onNotUpdated}) {
    final days = List<DayOfWeek>.from(selectedDays);
    if (selectedDays.contains(day)) {
      if (selectedDays.length > 1) {
        selectedDays = days..remove(day);
      } else {
        onNotUpdated?.call();
      }
    } else {
      selectedDays = days..add(day);
    }
  }

  ShiftModel copyWith({
    String? name,
    String? start,
    String? end,
    List<DayOfWeek>? availableDays,
    List<DayOfWeek>? selectedDays,
  }) {
    return ShiftModel(
      name: name ?? this.name,
      start: start ?? this.start,
      end: end ?? this.end,
      availableDays: availableDays ?? this.availableDays,
      selectedDays: selectedDays ?? this.selectedDays,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'shiftId': id,
      "index": selectedDays.map((e) => DayOfWeek.values.indexOf(e)).toList(),
    };
  }

  factory ShiftModel.fromMap(Map<String, dynamic> map) {
    return ShiftModel(
      id: map['shiftId'] as int,
      name: map['shiftName'] as String,
      start: map['shiftStart'],
      end: map['shiftEnd'],
      isSelected: map['isSelected'] as bool? ?? false,
      availableDays: List<DayOfWeek>.from(
        (List<int>.from(map['availableDay'])).map<DayOfWeek>((x) => DayOfWeek.values[x]),
      ),
      selectedDays: List<DayOfWeek>.from(
        (List<int>.from(map['selectedDay'])).map<DayOfWeek>((x) => DayOfWeek.values[x]),
      ),
    );
  }

  String toJson() => json.encode(toMap());

  factory ShiftModel.fromJson(String source) => ShiftModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  bool get stringify => true;

  @override
  List<Object> get props {
    return [
      name,
      start,
      end,
      availableDays,
      selectedDays,
    ];
  }
}

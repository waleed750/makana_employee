// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:intl/intl.dart';
import 'package:makanah/feature/logic/models/responses_models/pagination_model.dart';

class NotificationModel {
  Notifications? notifications;

  NotificationModel({this.notifications});

  NotificationModel.fromJson(Map<String, dynamic> json) {
    notifications = json['notifications'] != null ? Notifications.fromJson(json['notifications']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (notifications != null) {
      data['notifications'] = notifications!.toJson();
    }
    return data;
  }
}

class Notifications {
  PaginationModel? pagination;
  List<NotificationBodyModel>? allNotificationData;

  Notifications({this.pagination, this.allNotificationData});

  Notifications.fromJson(Map<String, dynamic> json) {
    pagination = json['pagination'] != null ? PaginationModel.fromJson(json['pagination']) : null;
    if (json['data'] != null) {
      allNotificationData = <NotificationBodyModel>[];
      json['data'].forEach((v) {
        allNotificationData!.add(NotificationBodyModel.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (pagination != null) {
      data['pagination'] = pagination!.toJson();
    }
    if (allNotificationData != null) {
      data['data'] = allNotificationData!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class NotificationBodyModel {
  final int id;
  final int type;
  final int? orderId;
  final int? orderType;
  final int? status;
  final String title;
  final String text;
  final DateTime createdAt;

  NotificationBodyModel({
    required this.id,
    required this.type,
    this.orderId,
    this.title = 'Makana Stylist',
    this.orderType,
    this.status,
    required this.text,
    // this.data,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      "id": id,
      "title": title,
      "text": text,
      "date": DateFormat('dd/MM/yyyy hh:mm a').format(createdAt),
      "type": type,
      "status": status,
      "orderType": orderType,
      "orderId": orderId,
    };
  }

  factory NotificationBodyModel.fromMap(Map<String, dynamic> map) {
    DateTime fromString(String date) {
      final dateRegExp = RegExp(r'^(\d{2}\/\d{2}\/\d{4})');
      final timeRegExp = RegExp(r'(\d{1,2}:\d{2} [APap][Mm])$');
      final dateValues = dateRegExp.firstMatch(date.trim())?.group(0)?.split("/");
      final timeValues = timeRegExp.firstMatch(date.trim())?.group(0)?.split(":");
      return DateTime(
        /// Year
        int.parse((dateValues!.last)),

        /// Month
        int.parse(dateValues[1]),

        /// Day
        int.parse(dateValues.first),

        /// Hour
        int.parse(timeValues!.first) < 12 ? int.parse(timeValues.first) + 12 : int.parse(timeValues.first),

        /// Minute
        int.parse(timeValues.last.split(" ").first),
      );
    }

    return NotificationBodyModel(
      id: map['id'] as int,
      type: map['type'] as int,
      orderId: map['orderId'] as int?,
      orderType: map['orderType'] as int?,
      status: map['status'] as int?,
      title: (map['title'] as String).isEmpty ? 'Makanah' : map['title'] as String,
      text: map['text'] as String,
      createdAt: fromString(map['date']),
    );
  }

  String toJson() => json.encode(toMap());

  factory NotificationBodyModel.fromJson(String source) => NotificationBodyModel.fromMap(json.decode(source) as Map<String, dynamic>);
}

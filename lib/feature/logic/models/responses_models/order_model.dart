// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:makanah/core/enums/order_status.dart';

import '../../../../core/enums/order_type.dart';

class OrderModel {
  final int id;
  final String name;
  final String image;
  final String time;
  final String section;
  final OrderType orderType;

  OrderModel({
    this.id = 0,
    this.name = '',
    this.image = '',
    this.time = '',
    this.section = '',
    this.orderType = OrderType.manService,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'orderId': id,
      'name': name,
      'image': image,
      'orderTypeText': section,
      'date': time,
      'orderType': orderType.id,
    };
  }

  factory OrderModel.fromMap(Map<String, dynamic> map) {
    return OrderModel(
      id: map['orderId'] as int,
      name: map['userName'] as String,
      orderType: OrderType.getType(map['orderType'] as int),
      section: map['orderTypeText'] as String,
      image: map['image'] as String,
      time: map['time'],
    );
  }

  String toJson() => json.encode(toMap());

  factory OrderModel.fromJson(String source) => OrderModel.fromMap(json.decode(source) as Map<String, dynamic>);
}

class OrderDetailsModel {
  final OrderInfo orderInfo;
  final List<ServiceInfo> serviceInfo;
  final List<ServiceOffer> serviceOffer;
  final ReververationInfoDto? reververationinfoDto;
  final PaymentInfoDto paymentInfoDto;
  final PackageInfo? packageInfo;

  OrderDetailsModel({
    required this.orderInfo,
    required this.serviceInfo,
    required this.serviceOffer,
    required this.reververationinfoDto,
    this.packageInfo,
    required this.paymentInfoDto,
  });

  factory OrderDetailsModel.fromJson(Map<String, dynamic> json) {
    return OrderDetailsModel(
      orderInfo: OrderInfo.fromJson(json['orderInfo'] as Map<String, dynamic>),
      serviceInfo: ((json['serviceInfo'] as List<dynamic>?) ?? []).map((e) => ServiceInfo.fromJson(e as Map<String, dynamic>)).toList(),
      serviceOffer: ((json['offerServiceInfo'] as List<dynamic>?) ?? []).map((e) => ServiceOffer.fromJson(e as Map<String, dynamic>)).toList(),
      reververationinfoDto: json['reververationinfoDto'] == null ? null : ReververationInfoDto.fromJson(json['reververationinfoDto'] as Map<String, dynamic>),
      paymentInfoDto: PaymentInfoDto.fromJson(json['paymentInfoDto'] as Map<String, dynamic>),
      packageInfo: json['packageInfo'] == null ? null : PackageInfo.fromJson(json['packageInfo'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'orderInfo': orderInfo.toJson(),
      'serviceInfo': serviceInfo.map((e) => e.toJson()).toList(),
      'reververationinfoDto': reververationinfoDto?.toJson(),
      'paymentInfoDto': paymentInfoDto.toJson(),
    };
  }
}

class OrderInfo {
  final OrderStatus status;
  final OrderType orderType;
  final String cancelText;

  OrderInfo({
    required this.status,
    required this.orderType,
    required this.cancelText,
  });

  factory OrderInfo.fromJson(Map<String, dynamic> json) {
    return OrderInfo(
      status: OrderStatus.getStatus(json['status'] as int),
      orderType: OrderType.getType(json['orderType'] as int),
      cancelText: json['cancelText'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'orderType': orderType.id,
      'cancelText': cancelText,
    };
  }
}

class ServiceInfo {
  final String name;
  final String employeeName;
  final String time;
  final String date;
  final num price;

  ServiceInfo({
    this.name = '',
    this.employeeName = '',
    this.time = '',
    this.price = 0,
    this.date = '',
  });

  factory ServiceInfo.fromJson(dynamic json) {
    if (json.runtimeType == String) {
      return ServiceInfo(name: json as String);
    }
    return ServiceInfo(
      employeeName: (json['employeeName'] ?? '') as String,
      time: (json['time'] ?? '') as String,
      date: (json['date'] ?? '') as String,
      name: json['name'] as String,
      price: (json['price'] ?? 0) as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'price': price,
    };
  }
}

class ReververationInfoDto {
  final String date;
  final String time;
  final String employeeName;

  ReververationInfoDto({
    required this.date,
    required this.time,
    required this.employeeName,
  });

  factory ReververationInfoDto.fromJson(Map<String, dynamic> json) {
    return ReververationInfoDto(
      date: json['date'] as String,
      time: json['time'] as String,
      employeeName: json['employeeName'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'date': date,
      'time': time,
      'employeeName': employeeName,
    };
  }
}

class PaymentInfoDto {
  final num servicePrice;
  final num vatPrice;
  final num dicountPrice;
  final num totalPrice;

  PaymentInfoDto({
    required this.servicePrice,
    required this.vatPrice,
    required this.dicountPrice,
    required this.totalPrice,
  });

  factory PaymentInfoDto.fromJson(Map<String, dynamic> json) {
    return PaymentInfoDto(
      servicePrice: json['servicePrice'] as num,
      vatPrice: json['vatPrice'] as num,
      dicountPrice: json['dicountPrice'] as num,
      totalPrice: json['totalPrice'] as num,
    );
  }

  Map<String, dynamic> toJson() => {
        "servicePrice": servicePrice,
        "vatPrice": vatPrice,
        "dicountPrice": dicountPrice,
        "totalPrice": totalPrice,
      };
}

class ServiceOffer {
  final String name;
  final num price;
  final List<ServiceInfo> services;

  ServiceOffer({
    required this.name,
    required this.price,
    required this.services,
  });

  factory ServiceOffer.fromJson(Map<String, dynamic> json) {
    return ServiceOffer(
      name: json['offerName'] as String,
      price: json['offerPrice'] as num,
      services: (json['offerServices'] as List<dynamic>).map((e) => ServiceInfo.fromJson(e as Map<String, dynamic>)).toList(),
    );
  }
}

class PackageInfo {
  final List<ServiceInfo> service;
  final String employeeName;
  final int id;
  final String packageName;
  final int numberOfVisit;
  final num price;
  final String visitDate;
  final String visitTime;

  PackageInfo({
    required this.service,
    required this.employeeName,
    required this.id,
    required this.packageName,
    required this.numberOfVisit,
    required this.price,
    required this.visitDate,
    required this.visitTime,
  });

  factory PackageInfo.fromJson(Map<String, dynamic> json) {
    return PackageInfo(
      service: List<ServiceInfo>.from(json['service'].map((e) => ServiceInfo.fromJson(e))),
      employeeName: (json['employeeName'] ?? '') as String,
      id: json['id'] as int,
      packageName: json['packageName'] as String,
      numberOfVisit: json['numberOfVisit'] as int,
      price: (json['price'] ?? 0) as int,
      visitDate: json['visitDate'] as String,
      visitTime: json['visitTime'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'service': service,
      'employeeName': employeeName,
      'id': id,
      'packageName': packageName,
      'numberOfVisit': numberOfVisit,
      'price': price,
      'visitDate': visitDate,
      'visitTime': visitTime,
    };
  }
}

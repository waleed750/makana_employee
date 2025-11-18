import 'package:makanah/core/enums/salon_type.dart';

class UserModel {
  final String id;
  final String userName;
  final String email;
  final String phone;
  final String lang;
  final bool isNotificationsAllowed;
  final bool status;
  final String imgProfile;
  final String token;
  final int typeUser;
  final bool activeCode;
  final String location;
  final String registerDate;
  final SalonType salonType;
  final int salonId;

  UserModel({
    this.id = "",
    this.userName = "",
    this.email = "",
    this.phone = "",
    this.lang = "ar",
    this.isNotificationsAllowed = false,
    this.status = false,
    this.imgProfile = "",
    this.token = "",
    this.typeUser = 3,
    this.activeCode = false,
    this.location = "",
    this.registerDate = "",
    this.salonType = SalonType.women,
    this.salonId = 0,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? 0,
      userName: json['userName'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      lang: json['lang'] ?? 'ar',
      isNotificationsAllowed: json['isAllowNotify'] ?? false,
      status: json['status'] ?? false,
      imgProfile: json['imgProfile'] ?? '',
      token: json['token'] ?? '',
      typeUser: json['typeUser'] ?? 4,
      activeCode: json['activeCode'] ?? false,
      location: json['location'] ?? '',
      registerDate: json['registerDate'] ?? '',
      salonType: SalonType.values.firstWhere((type) => type.id == json['salonType'], orElse: () => SalonType.men),
      salonId: json['salonId'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userName': userName,
      'email': email,
      'phone': phone,
      'lang': lang,
      'isAllowNotify': isNotificationsAllowed,
      'status': status,
      'imgProfile': imgProfile,
      'token': token,
      'typeUser': typeUser,
      'activeCode': activeCode,
      'location': location,
      'registerDate': registerDate,
      'salonType': salonType.id,
      'salonId': salonId,
    };
  }

  UserModel copyWith({
    String? id,
    String? userName,
    String? email,
    String? phone,
    String? lang,
    bool? isNotificationsAllowed,
    bool? status,
    String? imgProfile,
    String? token,
    int? typeUser,
    int? code,
    bool? activeCode,
    String? location,
    String? registerDate,
    SalonType? salonType,
    int? salonId,
  }) {
    return UserModel(
      id: id ?? this.id,
      userName: userName ?? this.userName,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      lang: lang ?? this.lang,
      isNotificationsAllowed: isNotificationsAllowed ?? this.isNotificationsAllowed,
      status: status ?? this.status,
      imgProfile: imgProfile ?? this.imgProfile,
      token: token ?? this.token,
      typeUser: typeUser ?? this.typeUser,
      activeCode: activeCode ?? this.activeCode,
      location: location ?? this.location,
      registerDate: registerDate ?? this.registerDate,
      salonType: salonType ?? this.salonType,
      salonId: salonId ?? this.salonId,
    );
  }
}

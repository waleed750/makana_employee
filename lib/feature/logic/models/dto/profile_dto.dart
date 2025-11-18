import 'dart:io';

class ProfileDto {
  String? name;
  File? image;

  ProfileDto({
    this.name,
    this.image,
  });

  Map<String, dynamic> toJson() => {
        "userName": name,
        "imgProfile": image,
      };
}

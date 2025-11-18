class SocialModel {
  final int id;
  final String title;
  final String icon;
  final String url;

  SocialModel({
    required this.id,
    required this.title,
    required this.icon,
    required this.url,
  });

  factory SocialModel.fromJson(Map<String, dynamic> json) {
    return SocialModel(
      id: json['id'],
      title: json['name'],
      icon: json['img'],
      url: json['url'],
    );
  }
}

class ReceiveFileDto {
  final String fileName, fileUrl;

  ReceiveFileDto({required this.fileName, required this.fileUrl});

  factory ReceiveFileDto.fromJson(Map<String, dynamic> json) => ReceiveFileDto(fileName: json['file_name'], fileUrl: json['file_url']);
}

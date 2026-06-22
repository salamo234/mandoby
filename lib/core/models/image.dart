class ImageModel {
  final String id;
  final String url;

  ImageModel({
    required this.id,
    required this.url,
  });

  // لتحويل الـ JSON القادم من السيرفر إلى كائن
  factory ImageModel.fromJson(Map<String, dynamic> json) {
    return ImageModel(
      id: json['id'].toString(), // نستخدم toString لضمان عدم وجود أخطاء في نوع البيانات
      url: json['url'],
    );
  }

  // هذه هي دالة الـ toJson التي كانت ناقصة
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'url': url,
    };
  }
}
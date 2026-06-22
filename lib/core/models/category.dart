class CategoryModel {
  final int id;
  final String name;        // اسم الفئة
  final String description; // وصف الفئة

  CategoryModel({
    required this.id,
    required this.name,
    required this.description,
  });

  // تحويل الجيسون إلى كائن
  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'],
      name: json['name'],
      description: json['description'],
    );
  }

  // تحويل الكائن إلى جيسون
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
    };
  }
}
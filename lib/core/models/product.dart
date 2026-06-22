class ProductModel {
  final int id;
  final String name;        // اسم المنتج
  final String description; // وصف المنتج
  final int minQuantity;    // أقل كمية للطلب
  final double discount;    // نسبة الخصم

  ProductModel({
    required this.id,
    required this.name,
    required this.description,
    required this.minQuantity,
    required this.discount,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      minQuantity: json['minQuantity'],
      // التحويل لـ double لضمان التعامل مع الخصومات المئوية
      discount: (json['discount'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'minQuantity': minQuantity,
      'discount': discount,
    };
  }
}
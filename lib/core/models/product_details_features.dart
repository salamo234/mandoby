class ProductDetailsFeaturePivot {
  final int productDetailId; // مفتاح التفاصيل (العمود الأساسي من جدول تفاصيل المنتج)
  final int featureId;       // مفتاح الميزة (العمود الأساسي من جدول الميزات)
  final String value;        // القيمة الناتجة عن الربط

  ProductDetailsFeaturePivot({
    required this.productDetailId,
    required this.featureId,
    required this.value,
  });

  factory ProductDetailsFeaturePivot.fromJson(Map<String, dynamic> json) {
    return ProductDetailsFeaturePivot(
      productDetailId: json['product_detail_id'],
      featureId: json['feature_id'],
      value: json['value'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'product_detail_id': productDetailId,
      'feature_id': featureId,
      'value': value,
    };
  }
}
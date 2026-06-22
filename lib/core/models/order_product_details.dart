class OrderProductPivotModel {
  final int orderId;           // مفتاح الطلب
  final int productDetailId;   // العمود الأساسي من "تفاصيل المنتج"
  final int quantity;          // الكمية المطلوبة
  final double price;          // السعر لحظة الطلب (مهم جداً للتوثيق التاريخي)
  final double discount;       // الخصم المطبق على هذا البند

  OrderProductPivotModel({
    required this.orderId,
    required this.productDetailId,
    required this.quantity,
    required this.price,
    required this.discount,
  });

  factory OrderProductPivotModel.fromJson(Map<String, dynamic> json) {
    return OrderProductPivotModel(
      orderId: json['order_id'],
      productDetailId: json['product_detail_id'],
      quantity: json['quantity'],
      price: (json['price'] as num).toDouble(),
      discount: (json['discount'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'order_id': orderId,
      'product_detail_id': productDetailId,
      'quantity': quantity,
      'price': price,
      'discount': discount,
    };
  }
}
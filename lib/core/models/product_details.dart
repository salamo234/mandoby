import 'package:mandoubi/core/models/product_details_features.dart';
import 'image.dart';
import 'order_product_details.dart'; // هذا هو مودل الربط الجديد الخاص بك

class ProductDetailsModel {
  final int id;
  final double price;
  final String status;

  // --- المفاتيح الأجنبية للربط ---
  final int companyId;
  final int categoryId;
  final int productId;

  // --- علاقة واحد لمتعدد مع الصور ---
  final List<ImageModel> images;

  // --- علاقة متعدد لمتعدد (Pivot) مع الميزات ---
  final List<ProductDetailsFeaturePivot>? featuresPivot;

  // --- علاقة متعدد لمتعدد (Pivot) مع الطلبات ---
  final List<OrderProductPivotModel>? orderProductDetails;

  ProductDetailsModel({
    required this.id,
    required this.price,
    required this.status,
    required this.companyId,
    required this.categoryId,
    required this.productId,
    required this.images,
    this.featuresPivot,
    this.orderProductDetails,
  });

  factory ProductDetailsModel.fromJson(Map<String, dynamic> json) {
    return ProductDetailsModel(
      id: json['id'],
      price: (json['price'] as num).toDouble(),
      status: json['status'],
      companyId: json['companyId'],
      categoryId: json['categoryId'],
      productId: json['productId'],

      images: (json['images'] as List<dynamic>)
          .map((item) => ImageModel.fromJson(item))
          .toList(),

      featuresPivot: (json['features_pivot'] as List?)
          ?.map((item) => ProductDetailsFeaturePivot.fromJson(item))
          .toList(),

      // الربط مع مودل الطلبات الجديد
      orderProductDetails: (json['order_product_details'] as List?)
          ?.map((item) => OrderProductPivotModel.fromJson(item))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'price': price,
      'status': status,
      'companyId': companyId,
      'categoryId': categoryId,
      'productId': productId,
      'images': images.map((img) => img.toJson()).toList(),
      'features_pivot': featuresPivot?.map((f) => f.toJson()).toList(),

      // إرسال علاقات الطلبات
      'order_product_details': orderProductDetails?.map((o) => o.toJson()).toList(),
    };
  }
}
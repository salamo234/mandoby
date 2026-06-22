import 'package:mandoubi/core/models/payment.dart';

import 'order_product_details.dart';

class OrderModel {
  final int id;
  final double totalPrice;
  final DateTime orderDate;
  final String status;
  final double commission;

  // الأوصاف المالية الجديدة
  final double paidAmount;      // المبلغ المدفوع
  final double remainingAmount; // المبلغ المتبقي

  final List<OrderProductPivotModel> orderItems;
  final List<PaymentModel>? payments;

  OrderModel({
    required this.id,
    required this.totalPrice,
    required this.orderDate,
    required this.status,
    required this.commission,
    required this.paidAmount,      // تم الإضافة
    required this.remainingAmount, // تم الإضافة
    required this.orderItems,
    this.payments,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['id'],
      totalPrice: (json['totalPrice'] as num).toDouble(),
      orderDate: DateTime.parse(json['orderDate']),
      status: json['status'],
      commission: (json['commission'] as num).toDouble(),

      // قراءة القيم المالية الجديدة
      paidAmount: (json['paidAmount'] as num).toDouble(),
      remainingAmount: (json['remainingAmount'] as num).toDouble(),

      orderItems: (json['order_items'] as List)
          .map((item) => OrderProductPivotModel.fromJson(item))
          .toList(),
      payments: (json['payments'] as List?)
          ?.map((item) => PaymentModel.fromJson(item))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'totalPrice': totalPrice,
      'orderDate': orderDate.toIso8601String(),
      'status': status,
      'commission': commission,

      // إرسال القيم المالية الجديدة
      'paidAmount': paidAmount,
      'remainingAmount': remainingAmount,

      'order_items': orderItems.map((item) => item.toJson()).toList(),
      'payments': payments?.map((p) => p.toJson()).toList(),
    };
  }
}
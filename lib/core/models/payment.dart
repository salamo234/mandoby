class PaymentModel {
  final int id;
  final int orderId;         // هذا هو المفتاح الأجنبي الذي يربط الدفعة بالطلب
  final DateTime date;       // تاريخ الدفعة
  final double amount;       // القيمة
  final String note;         // الملاحظة

  PaymentModel({
    required this.id,
    required this.orderId,
    required this.date,
    required this.amount,
    required this.note,
  });

  factory PaymentModel.fromJson(Map<String, dynamic> json) {
    return PaymentModel(
      id: json['id'],
      orderId: json['order_id'],
      date: DateTime.parse(json['date']),
      amount: (json['amount'] as num).toDouble(),
      note: json['note'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'order_id': orderId,
      'date': date.toIso8601String(),
      'amount': amount,
      'note': note,
    };
  }
}
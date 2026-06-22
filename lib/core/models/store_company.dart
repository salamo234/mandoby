class StoreCompanyPivotModel {
  final int storeId;           // العمود الأساسي من جدول المتاجر
  final int companyId;         // العمود الأساسي من جدول الشركات
  final int returnCount;       // عدد مرات الترجيع (البيانات الزائدة على العلاقة)

  StoreCompanyPivotModel({
    required this.storeId,
    required this.companyId,
    required this.returnCount,
  });

  factory StoreCompanyPivotModel.fromJson(Map<String, dynamic> json) {
    return StoreCompanyPivotModel(
      storeId: json['store_id'],
      companyId: json['company_id'],
      returnCount: json['return_count'] ?? 0, // التأكد من وجود قيمة افتراضية
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'store_id': storeId,
      'company_id': companyId,
      'return_count': returnCount,
    };
  }
}
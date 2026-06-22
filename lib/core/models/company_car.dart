class CarModel {
  final int id;
  final String vehicleType; // نوع المركبة
  final String driverName;  // اسم السائق
  final String plateNumber; // النمرة
  final int companyId;      // المفتاح الأجنبي لربط السيارة بالشركة (علاقة 1 لـ n)

  CarModel({
    required this.id,
    required this.vehicleType,
    required this.driverName,
    required this.plateNumber,
    required this.companyId,
  });

  // تحويل الجيسون إلى كائن
  factory CarModel.fromJson(Map<String, dynamic> json) {
    return CarModel(
      id: json['id'],
      vehicleType: json['vehicleType'],
      driverName: json['driverName'],
      plateNumber: json['plateNumber'],
      companyId: json['companyId'],
    );
  }

  // تحويل الكائن إلى جيسون
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'vehicleType': vehicleType,
      'driverName': driverName,
      'plateNumber': plateNumber,
      'companyId': companyId,
    };
  }
}
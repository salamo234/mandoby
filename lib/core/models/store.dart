import 'package:mandoubi/core/models/shipping_office.dart';
import 'package:mandoubi/core/models/store_company.dart';

class StoreModel extends UserModel {
  final String storeName;
  final String activityType;
  final List<StoreCompanyPivotModel>? companyRelations;

  StoreModel({
    required int id,
    required String name,
    required String email,
    required String password,
    required String phone,
    required String address,
    required String type,
    required this.storeName,
    required this.activityType,
    this.companyRelations,
  }) : super(
    id: id,
    name: name,
    email: email,
    password: password,
    phone: phone,
    address: address,
    type: type,
  );

  factory StoreModel.fromJson(Map<String, dynamic> json) {
    return StoreModel(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      password: json['password'],
      phone: json['phone'],
      address: json['address'],
      type: json['type'],
      storeName: json['storeName'],
      activityType: json['activityType'],
      // --- التعديل هنا: قراءة القائمة من الـ JSON ---
      companyRelations: (json['company_relations'] as List?)
          ?.map((item) => StoreCompanyPivotModel.fromJson(item))
          .toList(),
    );
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = super.toJson();
    data.addAll({
      'storeName': storeName,
      'activityType': activityType,
      // --- التعديل هنا: إرسال القائمة إلى الـ JSON ---
      'company_relations': companyRelations?.map((c) => c.toJson()).toList(),
    });
    return data;
  }
}
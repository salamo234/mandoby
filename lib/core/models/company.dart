import 'package:mandoubi/core/models/shipping_office.dart';
import 'package:mandoubi/core/models/store_company.dart';

class CompanyModel extends UserModel {
  final String companyName;
  final String description;
  final String logo;

  // علاقة متعدد لمتعدد مع المتاجر عبر الجدول الوسيط
  final List<StoreCompanyPivotModel> storeRelations;

  CompanyModel({
    required int id,
    required String name,
    required String email,
    required String password,
    required String phone,
    required String address,
    required String type,
    required this.companyName,
    required this.description,
    required this.logo,
    required this.storeRelations, // تم إزالة storeIds واستبدالها بالربط
  }) : super(
    id: id,
    name: name,
    email: email,
    password: password,
    phone: phone,
    address: address,
    type: type,
  );

  factory CompanyModel.fromJson(Map<String, dynamic> json) {
    return CompanyModel(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      password: json['password'],
      phone: json['phone'],
      address: json['address'],
      type: json['type'],
      companyName: json['companyName'],
      description: json['description'],
      logo: json['logo'],
      // تحويل قائمة العلاقات من الـ JSON
      storeRelations: (json['store_relations'] as List<dynamic>?)
          ?.map((item) => StoreCompanyPivotModel.fromJson(item))
          .toList() ?? [],
    );
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = super.toJson();
    data.addAll({
      'companyName': companyName,
      'description': description,
      'logo': logo,
      // إرسال قائمة العلاقات الوسيطة
      'store_relations': storeRelations.map((sr) => sr.toJson()).toList(),
    });
    return data;
  }
}
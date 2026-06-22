class UserModel {
  final int id;
  final String name;
  final String email;
  final String password;
  final String phone;
  final String address;
  final String type; // لتحديد نوع المستخدم (مثلاً: customer, delegate, manager)

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.password,
    required this.phone,
    required this.address,
    required this.type,
  });

  // لتحويل البيانات القادمة من الـ API إلى كائن (Object)
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      password: json['password'],
      phone: json['phone'],
      address: json['address'],
      type: json['type'],
    );
  }

  // لتحويل الكائن إلى JSON لإرساله للـ API (عند التسجيل مثلاً)
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'password': password,
      'phone': phone,
      'address': address,
      'type': type,
    };
  }
}
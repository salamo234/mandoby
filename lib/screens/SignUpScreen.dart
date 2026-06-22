import 'package:flutter/material.dart';
import 'dart:ui';
import '../utils/app_colors.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({Key? key}) : super(key: key);

  @override
  _RegisterScreenState createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  String accountType = 'شركة';
  String? selectedActivity;

  final List<String> companyActivities = ['غذائية', 'ملابس', 'غير ذلك'];
  final List<String> shopActivities = ['محل ملابس', 'محل غذائيات'];

  @override
  Widget build(BuildContext context) {
    const textStyle = TextStyle(fontFamily: 'Cairo', color: AppColors.deepNavy);

    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          // 1. الخلفية المدرجة
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [AppColors.backgroundTop, AppColors.backgroundBottom],
              ),
            ),
          ),

          // 2. المحتوى الرئيسي
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20.0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(40),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                  child: Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: AppColors.glassEffect,
                      borderRadius: BorderRadius.circular(40),
                      border: Border.all(color: Colors.white.withOpacity(0.1), width: 1.0),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text('إنشاء حساب', style: textStyle.copyWith(fontSize: 28, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 20),

                        // اختيار النوع
                        Row(
                          children: [
                            Expanded(child: _buildTypeButton('شركة', Icons.business, accountType == 'شركة')),
                            const SizedBox(width: 10),
                            Expanded(child: _buildTypeButton('محل', Icons.store, accountType == 'محل')),
                          ],
                        ),
                        const SizedBox(height: 20),

                        _buildInput('الاسم الكامل', Icons.person_outline),
                        _buildInput('البريد الإلكتروني', Icons.email_outlined),
                        _buildInput('كلمة المرور', Icons.lock_outline, isPassword: true),
                        _buildInput(accountType == 'شركة' ? 'اسم الشركة' : 'اسم المتجر', Icons.store_outlined),

                        // القائمة المنسدلة المعدلة (اللون متناسق)
                        _buildDropdown(),

                        _buildInput('العنوان', Icons.location_on_outlined),

                        const SizedBox(height: 20),

                        // زر التسجيل
                        Container(
                          width: double.infinity,
                          height: 60,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [AppColors.deepNavy, Color(0xFFD4AF37)],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(30),
                            boxShadow: [BoxShadow(color: AppColors.deepNavy.withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 5))],
                          ),
                          child: Material(
                            color: Colors.transparent,
                            child: InkWell(
                              borderRadius: BorderRadius.circular(30),
                              onTap: () {},
                              child: Center(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const Icon(Icons.check_circle_outline, color: Colors.white, size: 20),
                                    const SizedBox(width: 12),
                                    Text('تسجيل الحساب', style: textStyle.copyWith(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // القائمة المنسدلة المعدلة
  Widget _buildDropdown() {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: AppColors.deepNavy, width: 1.5),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          isExpanded: true,
          icon: const Icon(Icons.keyboard_arrow_down_rounded, color: AppColors.primaryGold),
          // تم تغيير لون القائمة المنسدلة ليتناسب مع الخلفية (بيج هادئ)
          dropdownColor: AppColors.backgroundTop,
          hint: Text('اختر نوع النشاط', style: TextStyle(color: AppColors.deepNavy.withOpacity(0.7), fontSize: 14)),
          value: selectedActivity,
          items: (accountType == 'شركة' ? companyActivities : shopActivities)
              .map((val) => DropdownMenuItem(
            value: val,
            child: Text(val, style: const TextStyle(color: AppColors.deepNavy, fontSize: 15, fontFamily: 'Cairo')),
          )).toList(),
          onChanged: (val) => setState(() => selectedActivity = val),
        ),
      ),
    );
  }

  Widget _buildTypeButton(String type, IconData icon, bool isSelected) {
    return GestureDetector(
      onTap: () => setState(() { accountType = type; selectedActivity = null; }),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.deepNavy : Colors.white.withOpacity(0.1),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: isSelected ? AppColors.primaryGold : Colors.transparent, width: 2),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: isSelected ? AppColors.primaryGold : AppColors.deepNavy),
            const SizedBox(width: 8),
            Text(type, style: TextStyle(color: isSelected ? Colors.white : AppColors.deepNavy, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }

  Widget _buildInput(String hint, IconData icon, {bool isPassword = false}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: AppColors.deepNavy, width: 1.5),
      ),
      child: TextField(
        obscureText: isPassword,
        textAlign: TextAlign.right,
        decoration: InputDecoration(
          hintText: hint,
          suffixIcon: Icon(icon, color: AppColors.deepNavy),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        ),
      ),
    );
  }
}
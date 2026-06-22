import 'package:flutter/material.dart';
import 'dart:ui'; // مطلوب لتأثير BackdropFilter

// تأكد من استيراد ملف الألوان الخاص بك
import '../utils/app_colors.dart';
import 'SignUpScreen.dart'; // تأكد أن هذا المسار صحيح لملف SignUpScreen

class LoginScreen extends StatelessWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // تنسيق النصوص
    const textStyle = TextStyle(fontFamily: 'Cairo', color: AppColors.deepNavy);

    return Scaffold(
      resizeToAvoidBottomInset: false, // لثبات الواجهة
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

          // 2. المحتوى المتمركز
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(40),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 48),
                    decoration: BoxDecoration(
                      color: AppColors.glassEffect,
                      borderRadius: BorderRadius.circular(40),
                      border: Border.all(color: Colors.white.withOpacity(0.1), width: 1.0),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Center(child: Text('تسجيل الدخول', style: textStyle.copyWith(fontSize: 36, fontWeight: FontWeight.w700))),
                        const SizedBox(height: 8),
                        Center(child: Container(height: 2.5, width: 65, decoration: BoxDecoration(color: AppColors.primaryGold, borderRadius: BorderRadius.circular(2)))),
                        const SizedBox(height: 48),

                        // حقل البريد الإلكتروني
                        _buildFieldLabel('البريد الإلكتروني', textStyle),
                        const SizedBox(height: 10),
                        _buildInputContainer(
                          child: const TextField(
                            textAlign: TextAlign.right,
                            style: TextStyle(color: AppColors.deepNavy, fontSize: 15),
                            decoration: InputDecoration(
                              hintText: 'example@domain.com',
                              hintStyle: TextStyle(color: AppColors.deepNavy, fontSize: 14),
                              suffixIcon: Icon(Icons.email_outlined, color: AppColors.deepNavy, size: 22),
                              border: InputBorder.none,
                              contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),

                        // حقل كلمة المرور
                        _buildFieldLabel('كلمة المرور', textStyle),
                        const SizedBox(height: 10),
                        _buildInputContainer(
                          child: const TextField(
                            obscureText: true,
                            textAlign: TextAlign.right,
                            style: TextStyle(color: AppColors.deepNavy, fontSize: 15),
                            decoration: InputDecoration(
                              hintText: '********',
                              hintStyle: TextStyle(color: AppColors.deepNavy, fontSize: 14),
                              suffixIcon: Icon(Icons.lock_outline, color: AppColors.deepNavy, size: 22),
                              border: InputBorder.none,
                              contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                            ),
                          ),
                        ),
                        const SizedBox(height: 48),

                        // --- زر الدخول ---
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
                                    const Icon(Icons.lock_open_rounded, color: Colors.white, size: 20),
                                    const SizedBox(width: 12),
                                    Text('دخول آمن', style: textStyle.copyWith(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),

                        // روابط إضافية
                        Center(
                          child: GestureDetector(
                            onTap: () {},
                            child: Text('تخطي', style: textStyle.copyWith(color: AppColors.deepNavy.withOpacity(0.9), fontSize: 16, fontWeight: FontWeight.w500, decoration: TextDecoration.underline)),
                          ),
                        ),
                        const SizedBox(height: 32),
                        const Divider(color: Colors.white24, height: 1),
                        const SizedBox(height: 32),

                        // --- رابط الانتقال لصفحة التسجيل ---
                        Center(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text('ليس لديك حساب؟ ', style: textStyle.copyWith(color: AppColors.deepNavy.withOpacity(0.8), fontSize: 14)),
                              GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(builder: (context) => const RegisterScreen()),
                                  );
                                },
                                child: Text('إنشاء حساب', style: textStyle.copyWith(color: AppColors.primaryGold, fontWeight: FontWeight.bold, fontSize: 14)),
                              ),
                            ],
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

  Widget _buildFieldLabel(String label, TextStyle textStyle) {
    return Align(alignment: Alignment.centerRight, child: Padding(padding: const EdgeInsets.only(right: 4.0), child: Text(label, style: textStyle.copyWith(fontWeight: FontWeight.w600))));
  }

  Widget _buildInputContainer({required Widget child}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: AppColors.deepNavy, width: 1.5),
      ),
      child: child,
    );
  }
}
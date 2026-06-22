import 'package:flutter/material.dart';
import '../utils/app_colors.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColors.backgroundTop, AppColors.backgroundBottom],
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // اللوغو
                Image.asset('assets/images/logo.png', width: 160),
                const SizedBox(height: 30), // تم تقليل المساحة لرفع النص

                // النص الترحيبي
                const Text(
                  'مرحباً بك في مندوبي',
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 32,
                    color: AppColors.deepNavy,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),

                // الجملة التوضيحية
                const Text(
                  'ثقة  ..  تفاهم  ..  مصداقية',
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 16,
                    color: AppColors.deepNavy,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                const SizedBox(height: 50),

                // زر تسجيل الدخول
                _buildGradientButton(context, 'تسجيل الدخول', '/login'),
                const SizedBox(height: 20),

                _buildGradientButton(context, 'إنشاء حساب', '/signup'),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // دالة موحدة لزر مدرج (Gradient Button)
  Widget _buildGradientButton(BuildContext context, String text, String route) {
    return Container(
      width: double.infinity,
      height: 60,
      decoration: BoxDecoration(
        // التدرج اللوني الذهبي/الكحلي الموحد
        gradient: const LinearGradient(
          colors: [AppColors.deepNavy, Color(0xFFD4AF37)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: AppColors.deepNavy.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 5),
          )
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(30),
          onTap: () => Navigator.pushNamed(context, route),
          child: Center(
            child: Text(
              text,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
                fontFamily: 'Cairo',
              ),
            ),
          ),
        ),
      ),
    );
  }
}
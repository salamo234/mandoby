import 'package:flutter/material.dart';

class AppColors {
  // --- ألوان الخلفية ---
  static const Color backgroundTop = Color(0xFFE2E2D6);    // بيج مخضر فاتح جداً (أعلى)
  static const Color backgroundBottom = Color(0xFF031D3B); // كحلي غامق عميق (أسفل)

  // --- ألوان النصوص والعناصر الأساسية ---
  static const Color deepNavy = Color(0xFF011429);        // كحلي ملكي داكن
  static const Color primaryGold = Color(0xFFD4AF37);     // ذهبي فاخر

  // --- تأثير البطاقة الزجاجية ---
  static const Color glassEffect = Color(0x3DFFFFFF);    // شفافية بيضاء لتأثير الزجاج

  // --- ألوان الحقول ---
  static const Color fieldBackground = Color(0xFFF0F0F0); // رمادي فاتح جداً للحقول
  static const Color fieldIconColor = Color(0xFF808B96);  // لون الأيقونات الرمادي

  // --- تدرج الزر (مموج ذهبي إلى كحلي) ---
  // تم ضبط الألوان لتعطي تأثير التموج عند استخدام LinearGradient مائل
  static const List<Color> buttonGradient = [
    Color(0xFFE6C05E), // ذهبي فاتح
    Color(0xFFD4AF37), // ذهبي وسطي
    Color(0xFF011429), // كحلي غامق (نقطة التموج والانتقال)
  ];

  static const Color buttonTextColor = Color(0xFFFFFFFF); // أبيض للنص داخل الزر
}
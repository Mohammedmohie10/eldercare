import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppStyles {
  // العنوان الكبير: اسم التطبيق وعناوين الشاشات
  static const TextStyle title = TextStyle(
    fontSize: 27,
    fontWeight: FontWeight.w700,
    color: AppColors.blackColor,
  );

  // عنوان القسم: "الغرف" و"آخر الأحداث"
  static const TextStyle sectionTitle = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w700,
    color: AppColors.blackColor,
  );

  // العنوان الصغير فوق الخانات واسم الغرفة
  static const TextStyle label = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.blackColor,
  );

  // النص العادي الرمادي: الوصف تحت العناوين
  static const TextStyle subtitle = TextStyle(
    fontSize: 15,
    height: 1.7,
    color: AppColors.greyColor,
  );

  // النص الصغير: الوقت وملاحظات الخصوصية
  static const TextStyle small = TextStyle(
    fontSize: 13,
    height: 1.7,
    color: AppColors.greyColor,
  );

  // الروابط: "نسيت كلمة المرور؟" و"عرض الكل"
  static const TextStyle link = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.primaryColor,
  );

  // نص الأزرار
  static const TextStyle button = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    color: AppColors.whiteColor,
  );
   // نص تابات البار السفلي (اللون بيجي من الـ Theme)
  static const TextStyle tabLabel = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w600,
  );
    // عنوان الكارت الغامق
  static const TextStyle statusTitle = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.w700,
    color: AppColors.whiteColor,
  );

  // وصف الكارت الغامق
  static const TextStyle statusDescription = TextStyle(
    fontSize: 15,
    height: 1.7,
    color: AppColors.whiteSoftColor,
  );

  // نص الشارة الصغيرة
  static const TextStyle badgeText = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w600,
    color: AppColors.whiteColor,
  );
    // اسم الغرفة وعنوان العنصر داخل الكروت
  static const TextStyle cardTitle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    color: AppColors.blackColor,
  );
  // رقم الحقيقة في شاشة الإنذار (0:00 و91%)
  static const TextStyle factValue = TextStyle(
    fontSize: 26,
    fontWeight: FontWeight.w700,
    color: AppColors.whiteColor,
  );

  // عنوان الرقم تحته
  static const TextStyle factLabel = TextStyle(
    fontSize: 13,
    color: AppColors.whiteSoftColor,
  );
}
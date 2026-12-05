import 'package:eldersafe_app/core/utils/app_colors.dart';
import 'package:eldersafe_app/core/utils/app_routes.dart';
import 'package:eldersafe_app/core/utils/app_styles.dart';
import 'package:eldersafe_app/core/widgets/custom_elevated_button.dart';
import 'package:flutter/material.dart';

class AckedScreen extends StatelessWidget {
  const AckedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColors.greenColor, AppColors.greenDarkColor],
          ),
        ),
        child: SafeArea(
          child: CustomScrollView(
            slivers: [
              SliverFillRemaining(
                hasScrollBody: false,
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: [
                      const SizedBox(height: 60),

                      // الدايرة البيضا وعلامة الصح
                      Container(
                        width: 104,
                        height: 104,
                        decoration: const BoxDecoration(
                          color: AppColors.whiteColor,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.check,
                          size: 56,
                          color: AppColors.greenColor,
                        ),
                      ),
                      const SizedBox(height: 24),

                      const Text(
                        'تم إبلاغ العائلة',
                        textAlign: TextAlign.center,
                        style: AppStyles.statusTitle,
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        'منى وكريم عرفوا إنك رايح لوالدك. هنكمّل نتابع الحالة.',
                        textAlign: TextAlign.center,
                        style: AppStyles.statusDescription,
                      ),

                      const Spacer(),
                      const SizedBox(height: 24),

                      // الأزرار
                      CustomElevatedButton(
                        text: 'تفاصيل الحدث',
                        backgroundColor: AppColors.whiteColor,
                        textStyle: AppStyles.button
                            .copyWith(color: AppColors.greenColor),
                        onPressed: () {
                          Navigator.pushNamed(
                            context,
                            AppRoutes.eventDetailsRoutename,
                          );
                          // لسه: هننقل لشاشة تفاصيل الحدث لما نعملها
                        },
                      ),
                      const SizedBox(height: 10),
                      CustomElevatedButton(
                        text: 'الرئيسية',
                        backgroundColor: AppColors.transparentColor,
                        borderColor: AppColors.whiteColor,
                        onPressed: () {
                          Navigator.pushNamedAndRemoveUntil(
                            context,
                            AppRoutes.homeRoutename,
                            (route) => false,
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
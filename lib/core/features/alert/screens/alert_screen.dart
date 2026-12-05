import 'dart:async';

import 'package:eldersafe_app/core/providers/fall_provider.dart';
import 'package:eldersafe_app/core/utils/app_colors.dart';
import 'package:eldersafe_app/core/utils/app_routes.dart';
import 'package:eldersafe_app/core/utils/app_styles.dart';
import 'package:eldersafe_app/core/widgets/alert_fact_box.dart';
import 'package:eldersafe_app/core/widgets/custom_elevated_button.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AlertScreen extends StatefulWidget {
  const AlertScreen({super.key});

  @override
  State<AlertScreen> createState() => _AlertScreenState();
}

class _AlertScreenState extends State<AlertScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    // بنعيد رسم الشاشة كل ثانية عشان العدّاد يتحدّث
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  // الوقت من لحظة السقوط للدلوقتي، بشكل 0:05 و1:07
  String _elapsed(DateTime? detectedAt) {
    if (detectedAt == null) return '0:00';
    var seconds = DateTime.now().difference(detectedAt).inSeconds;
    if (seconds < 0) seconds = 0;
    final minutes = seconds ~/ 60;
    final rest = (seconds % 60).toString().padLeft(2, '0');
    return '$minutes:$rest';
  }

  @override
  Widget build(BuildContext context) {
    final detectedAt = context.watch<FallProvider>().detectedAt;

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColors.redColor, AppColors.redDarkColor],
            stops: [0.0, 0.75],
          ),
        ),
        child: SafeArea(
          child: CustomScrollView(
            slivers: [
              SliverFillRemaining(
                hasScrollBody: false,
                child: Padding(
                  padding: const EdgeInsets.all(22),
                  child: Column(
                    children: [
                      const SizedBox(height: 30),

                      // الدايرة والموجات
                      SizedBox(
                        height: 240,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            _circle(230, AppColors.whiteGlassColor),
                            _circle(180, AppColors.whiteGlassColor),
                            Container(
                              width: 110,
                              height: 110,
                              decoration: const BoxDecoration(
                                color: AppColors.whiteColor,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.warning_amber_rounded,
                                size: 60,
                                color: AppColors.redColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),

                      // العنوان
                      const Text('احتمال سقوط', style: AppStyles.statusTitle),
                      const SizedBox(height: 6),
                      const Text('والدك', style: AppStyles.statusDescription),
                      const SizedBox(height: 22),

                      // مربعين الأرقام
                      Row(
                        children: [
                          Expanded(
                            child: AlertFactBox(
                              value: _elapsed(detectedAt),
                              label: 'من وقت الإنذار',
                            ),
                          ),
                          const SizedBox(width: 12),
                          const Expanded(
                            child: AlertFactBox(
                              value: '91%',
                              label: 'نسبة التأكد',
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),

                      // سطر التصعيد
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: AppColors.redDarkColor.withAlpha(140),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Text(
                          'لو حد ما أكّدش خلال 60 ثانية، هنبعت SMS للمسؤول الأساسي.',
                          style: AppStyles.statusDescription,
                        ),
                      ),

                      const Spacer(),
                      const SizedBox(height: 24),

                      // الأزرار
                      CustomElevatedButton(
                        text: 'أنا في الطريق',
                        backgroundColor: AppColors.whiteColor,
                        textStyle: AppStyles.button
                            .copyWith(color: AppColors.redDarkColor),
                        icon: const Icon(
                          Icons.check,
                          color: AppColors.redDarkColor,
                        ),
                        onPressed: () {
                          context.read<FallProvider>().acknowledge();
                          Navigator.pushReplacementNamed(
                            context,
                            AppRoutes.ackedRoutename,
                          );
                        },
                      ),
                      const SizedBox(height: 10),
                      CustomElevatedButton(
                        text: 'اتصل بها',
                        backgroundColor: AppColors.transparentColor,
                        borderColor: AppColors.whiteColor,
                        icon: const Icon(
                          Icons.phone,
                          color: AppColors.whiteColor,
                        ),
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('جاري الاتصال بوالدك…'),
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 8),
                      TextButton(
                        onPressed: () {
                          final messenger = ScaffoldMessenger.of(context);
                          context.read<FallProvider>().markFalseAlarm();
                          Navigator.pop(context);
                          messenger.showSnackBar(
                            const SnackBar(
                              content: Text('تم تسجيل إنذار غلط.'),
                            ),
                          );
                        },
                        child: Text(
                          'مش سقوط (إنذار غلط)',
                          style: AppStyles.button.copyWith(
                            fontSize: 14,
                            decoration: TextDecoration.underline,
                            decorationColor: AppColors.whiteColor,
                          ),
                        ),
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

  // دايرة شفافة للموجات حوالين العلامة
  Widget _circle(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}
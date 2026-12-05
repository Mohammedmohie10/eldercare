import 'package:eldersafe_app/core/utils/app_colors.dart';
import 'package:flutter/material.dart';

class ActivityStrip extends StatelessWidget {
  // 24 رقم: نشاط كل ساعة، وكل رقم بيحدد طول العمود
  final List<int> values;

  const ActivityStrip({super.key, required this.values});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 56,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          for (int i = 0; i < values.length; i++) ...[
            Expanded(
              child: Container(
                height: (values[i] * 1.7).clamp(6.0, 56.0).toDouble(),
                decoration: BoxDecoration(
                  color: AppColors.primaryColor,
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ),
            if (i != values.length - 1) const SizedBox(width: 3),
          ],
        ],
      ),
    );
  }
}
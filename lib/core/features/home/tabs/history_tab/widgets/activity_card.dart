import 'package:eldersafe_app/core/utils/app_colors.dart';
import 'package:eldersafe_app/core/utils/app_styles.dart';
import 'package:flutter/material.dart';

class ActivityCard extends StatelessWidget {
  // النسب بالترتيب: مشي، جلوس، وقوف، استلقاء
  final List<int> percents;

  const ActivityCard({super.key, required this.percents});

  static const _names = ['مشي', 'جلوس', 'وقوف', 'استلقاء'];
  static const _colors = [
    AppColors.walkColor,
    AppColors.sitColor,
    AppColors.standColor,
    AppColors.lieColor,
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.lineColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('توزيع النشاط', style: AppStyles.cardTitle),
          const SizedBox(height: 12),
          // الشريط الملوّن
          ClipRRect(
            borderRadius: BorderRadius.circular(9),
            child: SizedBox(
              height: 18,
              child: Row(
                children: [
                  for (int i = 0; i < percents.length; i++) ...[
                    Expanded(
                      flex: percents[i],
                      child: Container(color: _colors[i]),
                    ),
                    if (i != percents.length - 1) const SizedBox(width: 2),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          // الأسماء بنسبها: صفين في عمودين
          Wrap(
            runSpacing: 8,
            children: [
              for (int i = 0; i < _names.length; i++)
                SizedBox(
                  width: 140,
                  child: Row(
                    children: [
                      Container(
                        width: 12,
                        height: 12,
                        decoration: BoxDecoration(
                          color: _colors[i],
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text('${_names[i]} ${percents[i]}%',
                          style: AppStyles.small),
                    ],
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
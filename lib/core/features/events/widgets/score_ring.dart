import 'package:eldersafe_app/core/utils/app_colors.dart';
import 'package:eldersafe_app/core/utils/app_styles.dart';
import 'package:flutter/material.dart';

class ScoreRing extends StatelessWidget {
  // النسبة من 0 لـ 100
  final int percent;
  final Color color;

  const ScoreRing({
    super.key,
    required this.percent,
    this.color = AppColors.redColor,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 80,
      height: 80,
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox(
            width: 80,
            height: 80,
            child: CircularProgressIndicator(
              value: percent / 100,
              strokeWidth: 8,
              strokeCap: StrokeCap.round,
              backgroundColor: AppColors.lineColor,
              color: color,
            ),
          ),
          Text(
            '$percent%',
            style: AppStyles.cardTitle.copyWith(fontSize: 19),
          ),
        ],
      ),
    );
  }
}
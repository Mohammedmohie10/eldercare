import 'package:eldersafe_app/core/utils/app_colors.dart';
import 'package:eldersafe_app/core/utils/app_styles.dart';
import 'package:flutter/material.dart';

class AlertFactBox extends StatelessWidget {
  final String value;
  final String label;

  const AlertFactBox({
    super.key,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.whiteGlassColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Text(value, style: AppStyles.factValue),
          const SizedBox(height: 2),
          Text(label, style: AppStyles.factLabel),
        ],
      ),
    );
  }
}
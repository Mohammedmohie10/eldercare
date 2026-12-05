import 'package:eldersafe_app/core/utils/app_colors.dart';
import 'package:eldersafe_app/core/utils/app_styles.dart';
import 'package:flutter/material.dart';

class ChoiceChips extends StatelessWidget {
  final List<String> labels;
  final int selectedIndex;
  final ValueChanged<int> onChanged;

  const ChoiceChips({
    super.key,
    required this.labels,
    required this.selectedIndex,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (int i = 0; i < labels.length; i++)
          Padding(
            padding: const EdgeInsetsDirectional.only(end: 8),
            child: InkWell(
              borderRadius: BorderRadius.circular(20),
              onTap: () => onChanged(i),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 18, vertical: 9),
                decoration: BoxDecoration(
                  color: i == selectedIndex
                      ? AppColors.primaryColor
                      : AppColors.whiteColor,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: i == selectedIndex
                        ? AppColors.primaryColor
                        : AppColors.lineColor,
                  ),
                ),
                child: Text(
                  labels[i],
                  style: AppStyles.label.copyWith(
                    color: i == selectedIndex
                        ? AppColors.whiteColor
                        : AppColors.blackColor,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
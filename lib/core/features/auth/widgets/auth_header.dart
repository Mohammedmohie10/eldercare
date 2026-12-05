import 'package:flutter/material.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_styles.dart';

class AuthHeader extends StatelessWidget {
  final String subtitle;

  const AuthHeader({super.key, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 84,
          height: 84,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(28),
            gradient: const LinearGradient(
              begin: Alignment.topRight,
              end: Alignment.bottomLeft,
              colors: [AppColors.primaryColor, AppColors.primaryDarkColor],
            ),
          ),
          child: const Icon(Icons.wifi, color: AppColors.whiteColor, size: 44),
        ),
        const SizedBox(height: 18),
        const Text('ElderSafe', style: AppStyles.title),
        const SizedBox(height: 6),
        Text(subtitle, textAlign: TextAlign.center, style: AppStyles.subtitle),
      ],
    );
  }
}
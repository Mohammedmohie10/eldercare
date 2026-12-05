import 'dart:async';

import 'package:eldersafe_app/core/utils/app_colors.dart';
import 'package:eldersafe_app/core/utils/app_routes.dart';
import 'package:eldersafe_app/core/utils/app_styles.dart';
import 'package:flutter/material.dart';

// إشعار بينزل من فوق الشاشة ويختفي بعد 9 ثواني (محاكاة لإشعار Firebase)
class PushBanner {
  static OverlayEntry? _entry;
  static Timer? _timer;

  static void show({
    required String title,
    required String body,
    required VoidCallback onTap,
  }) {
    final overlay = AppRoutes.navigatorKey.currentState?.overlay;
    if (overlay == null) return;

    hide();
    _entry = OverlayEntry(
      builder: (context) => SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: -90, end: 0),
              duration: const Duration(milliseconds: 350),
              curve: Curves.easeOut,
              builder: (context, dy, child) => Transform.translate(
                offset: Offset(0, dy),
                child: child,
              ),
              child: Material(
                color: AppColors.whiteColor,
                elevation: 8,
                borderRadius: BorderRadius.circular(18),
                child: InkWell(
                  borderRadius: BorderRadius.circular(18),
                  onTap: () {
                    hide();
                    onTap();
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: AppColors.redColor,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.warning_amber_rounded,
                            color: AppColors.whiteColor,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(title, style: AppStyles.cardTitle),
                              const SizedBox(height: 2),
                              Text(body, style: AppStyles.small),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );

    overlay.insert(_entry!);
    _timer = Timer(const Duration(seconds: 9), hide);
  }

  static void hide() {
    _timer?.cancel();
    _entry?.remove();
    _entry = null;
  }
}
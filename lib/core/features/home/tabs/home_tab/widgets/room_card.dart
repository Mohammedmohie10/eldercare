import 'package:eldersafe_app/core/features/rooms/models/room.dart';
import 'package:eldersafe_app/core/utils/app_colors.dart';
import 'package:eldersafe_app/core/utils/app_styles.dart';
import 'package:eldersafe_app/core/widgets/status_badge.dart';
import 'package:flutter/material.dart';

class RoomCard extends StatelessWidget {
  final Room room;
  final VoidCallback onTap;

  const RoomCard({super.key, required this.room, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final subtitle =
        room.since == null ? room.status : '${room.status} · ${room.since}';

    return Material(
      color: AppColors.whiteColor,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: AppColors.lineColor),
          ),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: room.isOnline
                      ? AppColors.primarySoftColor
                      : AppColors.lineColor,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  room.icon,
                  color: room.isOnline
                      ? AppColors.primaryColor
                      : AppColors.greyColor,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(room.name, style: AppStyles.cardTitle),
                    const SizedBox(height: 2),
                    Text(subtitle, style: AppStyles.small),
                  ],
                ),
              ),
              room.isOnline
                  ? const StatusBadge(label: 'متصل', icon: Icons.wifi)
                  : const StatusBadge(
                      label: 'تحقق',
                      color: AppColors.yellowColor,
                      backgroundColor: AppColors.yellowSoftColor,
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
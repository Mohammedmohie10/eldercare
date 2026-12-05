import 'package:eldersafe_app/core/widgets/alert_step_tile.dart';
import 'package:eldersafe_app/core/features/home/tabs/family_tab/widgets/family_member_tile.dart';
import 'package:eldersafe_app/core/utils/app_colors.dart';
import 'package:eldersafe_app/core/utils/app_styles.dart';
import 'package:eldersafe_app/core/widgets/custom_elevated_button.dart';
import 'package:flutter/material.dart';

class FamilyTab extends StatelessWidget {
  const FamilyTab({super.key});

  // كارت أبيض بحدود فاتحة، بنحط جواه الصفوف
 
  Widget AppCard({required List<Widget> children}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.lineColor),
      ),
      child: Column(children: children),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        const Text('العائلة', style: AppStyles.title),
        const SizedBox(height: 4),
        const Text(
          'الأشخاص دول هيوصلهم إنذار السقوط.',
          style: AppStyles.subtitle,
        ),
        const SizedBox(height: 14),
        AppCard(
          children: const [
            FamilyMemberTile(
              name: 'أحمد (أنت)',
              subtitle: 'إشعار + SMS · مسؤول أساسي',
            ),
            Divider(height: 1, color: AppColors.lineColor),
            FamilyMemberTile(
              name: 'منى · أخت',
              subtitle: 'إشعار فقط',
              avatarColor: AppColors.avatarPurpleColor,
            ),
            Divider(height: 1, color: AppColors.lineColor),
            FamilyMemberTile(
              name: 'كريم · ابن عم',
              subtitle: 'دعوة مرسلة · في الانتظار',
              avatarColor: AppColors.avatarOrangeColor,
              isActive: false,
            ),
          ],
        ),
        const SizedBox(height: 12),
        CustomElevatedButton(
          text: 'إضافة فرد',
          onPressed: () {},
          backgroundColor: AppColors.whiteColor,
          borderColor: AppColors.lineColor,
          textStyle: AppStyles.button.copyWith(color: AppColors.primaryColor),
          icon: const Icon(Icons.add, color: AppColors.primaryColor),
        ),
        const SizedBox(height: 24),
        const Text('لو ما حدش رد', style: AppStyles.sectionTitle),
        const SizedBox(height: 12),
        AppCard(
          children: const [
            AlertStepTile(
              number: 1,
              title: 'فورًا',
              subtitle: 'إشعار لكل أفراد العائلة',
            ),
            Divider(height: 1, color: AppColors.lineColor),
            AlertStepTile(
              number: 2,
              title: 'بعد دقيقة',
              subtitle: 'رسالة SMS للمسؤول الأساسي',
            ),
            Divider(height: 1, color: AppColors.lineColor),
            AlertStepTile(
              number: 3,
              title: 'بعد 3 دقائق',
              subtitle: 'اقتراح الاتصال بالإسعاف 123 من التطبيق',
            ),
          ],
        ),
      ],
    );
  }
}
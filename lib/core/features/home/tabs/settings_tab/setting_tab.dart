import 'package:eldersafe_app/core/features/home/tabs/settings_tab/widgets/privacy_note.dart';
import 'package:eldersafe_app/core/features/home/tabs/settings_tab/widgets/setting_toggle_row.dart';
import 'package:eldersafe_app/core/services/alarm_player.dart';
import 'package:eldersafe_app/core/utils/app_colors.dart';
import 'package:eldersafe_app/core/utils/app_routes.dart';
import 'package:eldersafe_app/core/utils/app_styles.dart';
import 'package:eldersafe_app/core/widgets/app_card.dart';
import 'package:eldersafe_app/core/widgets/choice_chips.dart';
import 'package:eldersafe_app/core/widgets/custom_elevated_button.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SettingsTab extends StatefulWidget {
  const SettingsTab({super.key});

  @override
  State<SettingsTab> createState() => _SettingsTabState();
}

class _SettingsTabState extends State<SettingsTab> {
  int languageIndex = 0; // 0 = العربية، 1 = English
  bool inactivityAlert = true;
  bool dailyReport = false;
  bool askFirst = true;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        const Text('الإعدادات', style: AppStyles.title),
        const SizedBox(height: 16),

        // اللغة
        AppCard(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  Icon(Icons.language, color: AppColors.primaryColor),
                  SizedBox(width: 8),
                  Text('اللغة', style: AppStyles.cardTitle),
                ],
              ),
              const SizedBox(height: 12),
              ChoiceChips(
                labels: const ['العربية', 'English'],
                selectedIndex: languageIndex,
                onChanged: (index) {
                  setState(() {
                    languageIndex = index;
                  });
                },
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),

        // الإشعارات
        const Text('الإشعارات', style: AppStyles.sectionTitle),
        const SizedBox(height: 12),
        AppCard(
          child: Column(
            children: [
              const SettingToggleRow(
                title: 'إنذار السقوط',
                subtitle: 'دايمًا شغّال',
                value: true,
              ),
              const Divider(height: 1, color: AppColors.lineColor),
              SettingToggleRow(
                title: 'عدم حركة لفترة طويلة',
                subtitle: 'لو مفيش حركة أكتر من ساعتين في النهار',
                value: inactivityAlert,
                onChanged: (value) => setState(() => inactivityAlert = value),
              ),
              const Divider(height: 1, color: AppColors.lineColor),
              SettingToggleRow(
                title: 'تقرير يومي',
                subtitle: 'ملخص النشاط كل مساء',
                value: dailyReport,
                onChanged: (value) => setState(() => dailyReport = value),
              ),
              const Divider(height: 1, color: AppColors.lineColor),
              SettingToggleRow(
                title: 'اسأل والدك الأول',
                subtitle:
                    'لو الحالة مش مؤكدة، تظهر له "إنت كويس؟" 25 ثانية قبل ما نبلّغكم',
                value: askFirst,
                onChanged: (value) => setState(() => askFirst = value),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),

        // الخصوصية
        const Text('الخصوصية', style: AppStyles.sectionTitle),
        const SizedBox(height: 12),
        const PrivacyNote(
          text:
              'مفيش كاميرات. الصوت بيتحلل على الجهاز نفسه ومش بيتسجّل ولا بيتبعت لأي مكان. بنبعت بس نوع النشاط ووقته.',
        ),
        const SizedBox(height: 24),

        // الصوت (الجزء الجديد)
        const Text('الصوت', style: AppStyles.sectionTitle),
        const SizedBox(height: 12),
        CustomElevatedButton(
          text: 'اختبار صوت الإنذار',
          backgroundColor: AppColors.whiteColor,
          borderColor: AppColors.lineColor,
          textStyle: AppStyles.button.copyWith(color: AppColors.primaryColor),
          icon: const Icon(Icons.volume_up, color: AppColors.primaryColor),
          onPressed: () async {
            final messenger = ScaffoldMessenger.of(context);
            final ok = await context.read<AlarmPlayer>().playTest();
            messenger.showSnackBar(
              SnackBar(
                content: Text(
                  ok
                      ? 'لو سمعت الصوت يبقى الإنذار جاهز. ولو لأ، تأكد إن الموبايل مش على صامت.'
                      : 'المتصفح منع الصوت. حاول تدوس تاني.',
                ),
              ),
            );
          },
        ),
        const SizedBox(height: 24),

        // تسجيل الخروج
        CustomElevatedButton(
          text: 'تسجيل الخروج',
          backgroundColor: AppColors.whiteColor,
          borderColor: AppColors.lineColor,
          textStyle: AppStyles.button.copyWith(color: AppColors.redDarkColor),
          icon: const Icon(Icons.logout, color: AppColors.redDarkColor),
          onPressed: () {
            Navigator.pushNamedAndRemoveUntil(
              context,
              AppRoutes.loginRoutename,
              (route) => false,
            );
          },
        ),
      ],
    );
  }
}
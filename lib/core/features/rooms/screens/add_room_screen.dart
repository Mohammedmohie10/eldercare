import 'package:eldersafe_app/core/utils/app_colors.dart';
import 'package:eldersafe_app/core/utils/app_styles.dart';
import 'package:eldersafe_app/core/utils/validators.dart';
import 'package:eldersafe_app/core/widgets/alert_step_tile.dart';
import 'package:eldersafe_app/core/widgets/app_card.dart';
import 'package:eldersafe_app/core/widgets/custom_elevated_button.dart';
import 'package:eldersafe_app/core/widgets/custom_text_formfield.dart';
import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

class AddRoomScreen extends StatefulWidget {
  const AddRoomScreen({super.key});

  @override
  State<AddRoomScreen> createState() => _AddRoomScreenState();
}

class _AddRoomScreenState extends State<AddRoomScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _save() {
    if (_formKey.currentState!.validate()) {
      // لسه: هنحفظ الغرفة في Firebase بعدين
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('تم حفظ الغرفة')),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: const Text('إضافة غرفة', style: AppStyles.sectionTitle),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            // الخطوتين 1 و2 والكود
            AppCard(
              child: Column(
                children: [
                  const AlertStepTile(
                    number: 1,
                    title: 'شغّل الجهاز',
                    subtitle: 'وصّل الجهاز بالكهرباء وانتظر الضوء الأخضر',
                  ),
                  const Divider(height: 1, color: AppColors.lineColor),
                  const AlertStepTile(
                    number: 2,
                    title: 'امسح الكود',
                    subtitle: 'الكود مطبوع على الجهاز',
                  ),
                  const SizedBox(height: 4),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.whiteColor,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AppColors.lineColor),
                    ),
                    child: QrImageView(
                      data: 'ELDERSAFE-DEMO-0001',
                      size: 150,
                      eyeStyle: const QrEyeStyle(
                        eyeShape: QrEyeShape.square,
                        color: AppColors.primaryDarkColor,
                      ),
                      dataModuleStyle: const QrDataModuleStyle(
                        dataModuleShape: QrDataModuleShape.square,
                        color: AppColors.primaryDarkColor,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // الخطوة 3
            AppCard(
              child: Column(
                children: [
                  const AlertStepTile(
                    number: 3,
                    title: 'سمّي الغرفة',
                    subtitle: 'مثلًا: المطبخ',
                  ),
                  CustomTextFormField(
                    controller: _nameController,
                    hintText: 'المطبخ',
                    validator: Validators.required,
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
            const SizedBox(height: 20),

            CustomElevatedButton(
              text: 'حفظ الغرفة',
              icon: const Icon(Icons.check, color: AppColors.whiteColor),
              onPressed: _save,
            ),
          ],
        ),
      ),
    );
  }
}
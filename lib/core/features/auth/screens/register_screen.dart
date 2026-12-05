import 'package:eldersafe_app/core/utils/app_routes.dart';
import 'package:flutter/material.dart';
import '../../../utils/app_styles.dart';
import '../../../utils/validators.dart';
import '../../../widgets/custom_elevated_button.dart';
import '../../../widgets/custom_text_formfield.dart';
import '../widgets/auth_header.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _register() {
    if (_formKey.currentState!.validate()) {
      Navigator.pushNamedAndRemoveUntil(
        context,
         AppRoutes.homeRoutename,
        (route) => false,
);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                const AuthHeader(
                  subtitle: 'اعمل حساب وابدأ تطمّن على أهلك',
                ),
                const SizedBox(height: 28),
                CustomTextFormField(
                  controller: _nameController,
                  labelText: 'الاسم',
                  hintText: 'اسمك',
                  prefixIcon: Icons.person_outline,
                  validator: Validators.required,
                ),
                const SizedBox(height: 14),
                CustomTextFormField(
                  controller: _emailController,
                  labelText: 'البريد الإلكتروني',
                  hintText: 'name@example.com',
                  prefixIcon: Icons.mail_outline,
                  keyboardType: TextInputType.emailAddress,
                  validator: Validators.email,
                ),
                const SizedBox(height: 14),
                CustomTextFormField(
                  controller: _passwordController,
                  labelText: 'كلمة المرور',
                  hintText: '••••••••',
                  prefixIcon: Icons.lock_outline,
                  isPassword: true,
                  validator: Validators.password,
                ),
                const SizedBox(height: 24),
                CustomElevatedButton(
                  text: 'إنشاء الحساب',
                  onPressed: _register,
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('عندك حساب؟', style: AppStyles.small),
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('تسجيل الدخول', style: AppStyles.link),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
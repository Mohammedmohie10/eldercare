import 'package:eldersafe_app/core/utils/app_routes.dart';
import 'package:flutter/material.dart';
import '../../../utils/app_styles.dart';
import '../../../utils/validators.dart';
import '../../../widgets/custom_elevated_button.dart';
import '../../../widgets/custom_text_formfield.dart';
import '../widgets/auth_header.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _login() {
    if (_formKey.currentState!.validate()) {
     Navigator.pushReplacementNamed(context, AppRoutes.homeRoutename);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                const SizedBox(height: 24),
                const AuthHeader(
                  subtitle: 'اطمّن على أهلك من غير ما تقلقهم',
                ),
                const SizedBox(height: 28),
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
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: TextButton(
                    onPressed: () {},
                    child: const Text(
                      'نسيت كلمة المرور؟',
                      style: AppStyles.link,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                CustomElevatedButton(text: 'دخول', onPressed: _login),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('معندكش حساب؟', style: AppStyles.small),
                    TextButton(
                     onPressed: () =>
                     Navigator.pushNamed(context, AppRoutes.registerRoutename),
                      child: const Text('حساب جديد', style: AppStyles.link),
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
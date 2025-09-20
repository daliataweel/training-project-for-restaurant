import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_email_textfield.dart';
import '../widgets/custom_password_textfiled.dart';
import '../utils/strings.dart';
import 'login_page.dart';

class ForgetPasswordPage extends StatefulWidget {
  const ForgetPasswordPage({super.key});

  @override
  State<ForgetPasswordPage> createState() => _ForgetPasswordPageState();
}

class _ForgetPasswordPageState extends State<ForgetPasswordPage> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  Future<void> _resetPassword() async {
    // ✅ تحقق أن كل الحقول ليست فارغة
    if (emailController.text.isEmpty ||
        newPasswordController.text.isEmpty ||
        confirmPasswordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill in all fields')),
      );
      return;
    }

    // ✅ تحقق أن الحقل الأخير يطابق الحقل الثاني
    if (confirmPasswordController.text != newPasswordController.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Confirm password must not be empty and must match the new password',
          ),
        ),
      );
      return;
    }

    // ✅ حفظ البيانات في SharedPreferences
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('email', emailController.text.trim());
    await prefs.setString('password', newPasswordController.text);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Password reset successfully')),
    );

    // ✅ الانتقال لصفحة تسجيل الدخول
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text(
          'Reset Password',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF00394D),
              Color(0xFF001F29),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              CustomEmailTextField(
                controller: emailController,
                hintText: AppStrings.usernameHint,
              ),
              const SizedBox(height: 20),

              CustomPasswordTextField(
                controller: newPasswordController,
                hintText: AppStrings.newPassword,
              ),
              const SizedBox(height: 20),

              CustomPasswordTextField(
                controller: confirmPasswordController,
                hintText: AppStrings.confirmPasswordHint,
              ),
              const SizedBox(height: 30),

              CustomButton(
                text: AppStrings.resetPasswordButton,
                onPressed: _resetPassword,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

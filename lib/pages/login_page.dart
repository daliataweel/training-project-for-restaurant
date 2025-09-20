import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:io';
import '../pages/owner.dart';

// استيراد الصفحات
import '../pages/forget_password_page.dart';
import '../pages/sign_up.dart';
import 'customer.dart'; // صفحة العميل

// استيراد النصوص
import '../utils/strings.dart';

// استيراد الـ widgets المخصصة
import '../widgets/custom_email_textfield.dart';
import '../widgets/custom_password_textfiled.dart';
import '../widgets/custom_button.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  String _result = "";

  Future<void> login() async {
    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      setState(() => _result = AppStrings.fieldRequired);
      return;
    }

    final url = Uri.parse(
      "http://localhost:84/daliaapp/login.php?email=$email&password=$password",
    );

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        if (data["success"] == true) {
          final role = data['role'];
          final ownerId = data['id'];

          if (role == 'customer') {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => CustomerPage(userId: ownerId),
              ),
            );
          } else if (role == 'owner') {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => OwnerPage(ownerId: ownerId),
              ),
            );
          } else {
            setState(() => _result = "نوع المستخدم غير معروف.");
          }
        } else {
          setState(() => _result = data["message"] ?? "خطأ في تسجيل الدخول");
        }
      } else {
        setState(() => _result = AppStrings.registrationFailed);
      }
    } catch (e) {
      setState(() => _result = "خطأ في الاتصال: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
        title: null,
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFFFA726), // برتقالي دافئ
              Color(0xFFFFCC80), // برتقالي فاتح/كريمي
              Color(0xFFFFF3E0), // أبيض مائل للبيج
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            children: [
              const SizedBox(height: 80),
              Center(
                child: Image.file(
                  File(r'C:\Users\PC\Downloads\dalia.png'), // عدلي مسار الصورة
                  height: 150,
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(height: 40),

              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    CustomEmailTextField(
                      controller: _emailController,
                      hintText: AppStrings.usernameHint,
                    ),
                    const SizedBox(height: 20),
                    CustomPasswordTextField(
                      controller: _passwordController,
                      hintText: AppStrings.passwordHint,
                    ),
                    const SizedBox(height: 20),
                    CustomButton(
                      text: AppStrings.loginButton,
                      onPressed: login,
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ForgetPasswordPage(),
                              ),
                            );
                          },
                          child: Text(
                            AppStrings.forgetPasswordLink,
                            style: const TextStyle(
                              color: Colors.brown,
                              fontSize: 14,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => SignUpPage(),
                              ),
                            );
                          },
                          child: Text(
                            AppStrings.signUp,
                            style: const TextStyle(
                              color: Colors.deepOrange,
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      _result,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.redAccent,
                        fontSize: 14,
                      ),
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

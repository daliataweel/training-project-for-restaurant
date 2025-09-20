import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../utils/strings.dart';
import '../widgets/custom_email_textfield.dart';
import '../widgets/custom_password_textfiled.dart';
import '../widgets/custom_button.dart';
import '../pages/customer.dart';
import '../pages/owner.dart';
import 'dart:convert';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _dobController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  String _selectedRole = "customer";
  String _selectedGender = "Male";
  String _result = "";

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2000),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        _dobController.text = picked.toIso8601String().split('T')[0];
      });
    }
  }

  Future<void> _signUp() async {
    const String url = "http://localhost:84/daliaapp/sign_up.php";

    final response = await http.post(
      Uri.parse(url),
      body: {
        "username": _usernameController.text,
        "gender": _selectedGender,
        "dob": _dobController.text,
        "location": _locationController.text,
        "phone": _phoneController.text,
        "email": _emailController.text,
        "password": _passwordController.text,
        "role": _selectedRole,
      },
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      if (data["success"] == true) {
        int userId = int.parse(data["user_id"].toString());

        if (_selectedRole == "customer") {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => CustomerPage(userId: userId)),
          );
        } else if (_selectedRole == "owner") {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => OwnerPage(ownerId: userId)),
          );
        }
      } else {
        setState(() => _result = data["message"] ?? AppStrings.registrationFailed);
      }
    } else {
      setState(() => _result = AppStrings.registrationFailed);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF3E0), // خلفية فاتحة (برتقالي باهت)
      appBar: AppBar(
        
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Card(
          elevation: 8,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          color: Colors.white,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  const SizedBox(height: 10),
                  Text(AppStrings.signUpTitle,
                      style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFFD84315),
                      )),
                  const SizedBox(height: 20),

                  // Username
                  TextFormField(
                    controller: _usernameController,
                    decoration: _inputDecoration(AppStrings.usernameHint, Icons.person),
                    validator: (value) => value?.isEmpty ?? true ? AppStrings.fieldRequired : null,
                  ),
                  const SizedBox(height: 15),

                  // Gender
                  Align(
                      alignment: Alignment.centerLeft,
                      child: Text(AppStrings.genderLabel,
                          style: const TextStyle(fontWeight: FontWeight.bold))),
                  Row(
                    children: [
                      Expanded(
                        child: RadioListTile<String>(
                          title: Text(AppStrings.maleOption),
                          value: "Male",
                          groupValue: _selectedGender,
                          activeColor: const Color(0xFFD84315),
                          onChanged: (value) => setState(() => _selectedGender = value!),
                        ),
                      ),
                      Expanded(
                        child: RadioListTile<String>(
                          title: Text(AppStrings.femaleOption),
                          value: "Female",
                          groupValue: _selectedGender,
                          activeColor: const Color(0xFFD84315),
                          onChanged: (value) => setState(() => _selectedGender = value!),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),

                  // DOB
                  TextFormField(
                    controller: _dobController,
                    readOnly: true,
                    decoration: _inputDecoration(AppStrings.dobHint, Icons.calendar_today),
                    onTap: () => _selectDate(context),
                  ),
                  const SizedBox(height: 15),

                  // Location
                  TextFormField(
                    controller: _locationController,
                    decoration: _inputDecoration(AppStrings.locationHint, Icons.location_on),
                  ),
                  const SizedBox(height: 15),

                  // Phone
                  TextFormField(
                    controller: _phoneController,
                    decoration: _inputDecoration(AppStrings.phoneHint, Icons.phone),
                  ),
                  const SizedBox(height: 15),

                  // Email
                  CustomEmailTextField(
                    controller: _emailController,
                    hintText: AppStrings.emailHint,
                  ),
                  const SizedBox(height: 15),

                  // Password
                  CustomPasswordTextField(
                    controller: _passwordController,
                    hintText: AppStrings.passwordHint,
                  ),
                  const SizedBox(height: 15),

                  // Confirm Password
                  TextFormField(
                    controller: _confirmPasswordController,
                    obscureText: true,
                    decoration: _inputDecoration(AppStrings.confirmPasswordHint, Icons.lock_outline),
                    validator: (value) {
                      if (value != _passwordController.text) {
                        return AppStrings.passwordsDontMatch;
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 20),

                  // Role
                  Align(
                      alignment: Alignment.centerLeft,
                      child: Text(AppStrings.roleLabel,
                          style: const TextStyle(fontWeight: FontWeight.bold))),
                  Row(
                    children: [
                      Expanded(
                        child: RadioListTile<String>(
                          title: Text(AppStrings.customerRole),
                          value: "customer",
                          groupValue: _selectedRole,
                          activeColor: const Color(0xFFD84315),
                          onChanged: (value) => setState(() => _selectedRole = value!),
                        ),
                      ),
                      Expanded(
                        child: RadioListTile<String>(
                          title: Text(AppStrings.ownerRole),
                          value: "owner",
                          groupValue: _selectedRole,
                          activeColor: const Color(0xFFD84315),
                          onChanged: (value) => setState(() => _selectedRole = value!),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 25),

                  // Button
                  CustomButton(
                    text: " ${AppStrings.signUpButton}",
                    onPressed: () {
                      if (_formKey.currentState?.validate() ?? false) {
                        _signUp();
                      }
                    },
                  ),
                  const SizedBox(height: 15),

                  Text(_result, textAlign: TextAlign.center, style: const TextStyle(color: Colors.red)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, color: const Color(0xFFD84315)),
      filled: true,
      fillColor: const Color(0xFFFFF8E1),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
    );
  }
}

import 'package:flutter/material.dart';

class CustomPasswordTextField extends StatefulWidget {
  final TextEditingController controller;
  final String hintText;

  const CustomPasswordTextField({
    super.key,
    required this.controller,
    this.hintText = 'Password',
  });

  @override
  State<CustomPasswordTextField> createState() => _CustomPasswordTextFieldState();
}

class _CustomPasswordTextFieldState extends State<CustomPasswordTextField> {
  String? validationMessage;
  Color messageColor = Colors.red;
  bool _obscureText = true; // للتحكم في الإظهار والإخفاء

  void validatePassword(String value) {
    if (value.isEmpty) {
      setState(() {
        validationMessage = null;
      });
      return;
    }

    bool hasMinLength = value.length >= 8;
    bool hasUppercase = value.contains(RegExp(r'[A-Z]'));
    bool hasSpecialChar = value.contains(RegExp(r'[!@#\$&*~]'));

    if (!hasMinLength || !hasUppercase || !hasSpecialChar) {
      setState(() {
        validationMessage = 'Password must:\n'
            '- At least 8 characters\n'
            '- 1 uppercase letter\n'
            '- 1 special character';
        messageColor = Colors.red;
      });
    } else {
      setState(() {
        validationMessage = 'Strong password ✔';
        messageColor = Colors.green;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: widget.controller,
          obscureText: _obscureText,
          onChanged: validatePassword,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          decoration: InputDecoration(
            hintText: widget.hintText,
            hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
            prefixIcon: const Icon(Icons.lock_outline, color: Colors.deepOrange),
            suffixIcon: IconButton(
              icon: Icon(
                _obscureText ? Icons.visibility_off : Icons.visibility,
                color: Colors.orange,
              ),
              onPressed: () {
                setState(() {
                  _obscureText = !_obscureText;
                });
              },
            ),
            filled: true,
            fillColor: const Color(0xFFFFF8E1), // خلفية كريمية فاتحة
            contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide(color: Colors.orange.shade200, width: 1.2),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: Colors.deepOrange, width: 1.8),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: Colors.red, width: 1.5),
            ),
          ),
        ),
        if (validationMessage != null) ...[
          const SizedBox(height: 6),
          Text(
            validationMessage!,
            style: TextStyle(
              color: messageColor,
              fontSize: 13,
              fontWeight: FontWeight.w500,
              height: 1.4,
            ),
          ),
        ],
      ],
    );
  }
}

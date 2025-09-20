import 'package:flutter/material.dart';

class CustomEmailTextField extends StatefulWidget {
  final TextEditingController controller;
  final String hintText;

  const CustomEmailTextField({
    super.key,
    required this.controller,
    this.hintText = 'Email',
  });

  @override
  State<CustomEmailTextField> createState() => _CustomEmailTextFieldState();
}

class _CustomEmailTextFieldState extends State<CustomEmailTextField> {
  String? validationMessage;
  Color messageColor = Colors.red;

  void validateEmail(String value) {
    if (value.isEmpty) {
      setState(() {
        validationMessage = null;
      });
    } else if (!value.contains('@')) {
      setState(() {
        validationMessage = 'Invalid email';
        messageColor = Colors.red;
      });
    } else {
      setState(() {
        validationMessage = 'Valid email';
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
          onChanged: validateEmail,
          keyboardType: TextInputType.emailAddress,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          decoration: InputDecoration(
            hintText: widget.hintText,
            hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
            prefixIcon: const Icon(Icons.email_outlined, color: Colors.deepOrange),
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
            ),
          ),
        ],
      ],
    );
  }
}

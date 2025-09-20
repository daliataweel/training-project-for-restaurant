import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;

  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 55,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16), // زوايا ناعمة أكثر
          ),
          padding: EdgeInsets.zero,
          elevation: 6, // ظل خفيف
          backgroundColor: Colors.transparent, // شفاف لأننا بنستخدم Ink
          shadowColor: Colors.orangeAccent.withOpacity(0.5), // ظل برتقالي
        ),
        child: Ink(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color(0xFFFF7043), // برتقالي داكن فاتح للشهية
                Color(0xFFFFA726), // برتقالي ذهبي
                Color(0xFFFFCC80), // كريمي دافئ
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.all(Radius.circular(16)),
          ),
          child: Container(
            alignment: Alignment.center,
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Colors.white, // أبيض واضح
                letterSpacing: 1.2, // مسافة بسيطة بين الحروف
              ),
            ),
          ),
        ),
      ),
    );
  }
}

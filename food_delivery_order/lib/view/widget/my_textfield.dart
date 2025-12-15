import 'package:flutter/material.dart';

class MyTextfield extends StatelessWidget {
  final String textHint;
  final IconData icon;

  const MyTextfield({
    super.key,
    required this.textHint,
    required this.icon,
  });
  

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 40,

      child: TextField(
        decoration: InputDecoration(
          hintText: textHint,
          filled: true,
          fillColor: Colors.grey[350],
          contentPadding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide.none,
          ),
          prefixIcon: Icon(icon),
        ),
      ),
    );
  }
}
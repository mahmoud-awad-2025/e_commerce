import 'package:flutter/material.dart';

class custom extends StatelessWidget {
  const custom({
    super.key,
    required this.title,
    required this.name,
    this.suffixIcon,
    this.obscureText = false,
  });
  final String title;
  final String name;
  final Widget? suffixIcon;
  final bool obscureText;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
        SizedBox(height: 20),
        TextField(
          obscureText: obscureText,
          decoration: InputDecoration(
            filled: true,
            fillColor: Color(0xffFFFFFF),
            hintText: name,

            suffixIcon: suffixIcon,
            //hintStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide: BorderSide(color: Color(0xffE5E7EB)),
            ),
          ),
        ),
      ],
    );
  }
}

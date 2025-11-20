import 'package:flutter/material.dart';

class CustomTextWidget extends StatelessWidget {
  const CustomTextWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      'Kota Attack',

      style: TextStyle(
        fontSize: 48,
        fontWeight: FontWeight.w900,
        color: Color(0xff000000),
      ),
    );
  }
}

import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.text,
    required this.backGroundColor,
    this.textColor,
    this.borderRadius,
    this.onTap,
    required this.width,
    required this.height,
  });
  final String text;
  final Color backGroundColor;
  final Color? textColor;
  final BorderRadius? borderRadius;
  final void Function()? onTap;
  final double width, height;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: backGroundColor,
          borderRadius: borderRadius,
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              color: textColor,
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}

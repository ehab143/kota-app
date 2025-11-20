import 'package:flutter/material.dart';

class CustomContainerWidget extends StatelessWidget {
  const CustomContainerWidget({
    super.key,
    this.borderRadius,
    required this.width,
    required this.height,
    this.boxShadow,
    this.child,
    required this.color,
  });
  final List<BoxShadow>? boxShadow;
  final BorderRadius? borderRadius;
  final double width, height;
  final Widget? child;
  final Color color;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        boxShadow: boxShadow ?? [BoxShadow()],
        color: color,
        borderRadius: borderRadius,
      ),
      child: child,
    );
  }
}

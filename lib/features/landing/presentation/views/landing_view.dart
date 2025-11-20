import 'package:flutter/material.dart';
import 'package:kota_app/features/landing/presentation/views/widgets/landing_view_body.dart';

class LandingView extends StatelessWidget {
  const LandingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(resizeToAvoidBottomInset: true, body: LandingViewBody());
  }
}

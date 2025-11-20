import 'package:flutter/material.dart';
import 'package:kota_app/constant.dart';
import 'package:kota_app/features/splash/presentation/views/widgets/custom_text_widget.dart';

import 'lower_landing_section.dart';

class LandingViewBody extends StatelessWidget {
  const LandingViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            width: MediaQuery.of(context).size.width,
            height: 60,
            color: kPrimaryColor,
          ),
          SizedBox(height: 70),
          CustomTextWidget(),
          SizedBox(height: 27),
          Image(image: AssetImage('assets/images/logo.png')),
          SizedBox(height: 27),
      
          LowerLandingSection(),
        ],
      ),
    );
  }
}

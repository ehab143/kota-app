import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:kota_app/constant.dart';
import 'package:kota_app/core/utils/app_router.dart';

import 'custom_container_widget.dart';
import 'custom_text_widget.dart';

class SplashViewBody extends StatefulWidget {
  const SplashViewBody({super.key});

  @override
  State<SplashViewBody> createState() => _SplashViewBodyState();
}

class _SplashViewBodyState extends State<SplashViewBody> {
  @override
  void initState() {
    Future.delayed(Duration(seconds: 2), () {
      GoRouter.of(context).push(AppRouter.kLandingView);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: CustomContainerWidget(
            color: kPrimaryColor,
            width: 110,
            height: 95,
            borderRadius: BorderRadius.only(bottomRight: Radius.circular(84)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),

                spreadRadius: 1,
                blurRadius: 9,
                offset: Offset(0, 2),
              ),
            ],
          ),
        ),
        SizedBox(height: 120),

        CustomTextWidget(),

        SizedBox(height: 16),
        Image(image: AssetImage(kLogo)),
        SizedBox(height: 100),

        Align(
          alignment: Alignment.bottomRight,
          child: CustomContainerWidget(
            color: kPrimaryColor,
            width: 250,
            height: 140,
            borderRadius: BorderRadius.only(topLeft: Radius.circular(84)),
          ),
        ),
      ],
    );
  }
}

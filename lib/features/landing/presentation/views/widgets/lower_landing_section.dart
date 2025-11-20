import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:kota_app/constant.dart';
import 'package:kota_app/core/utils/app_router.dart';
import 'package:kota_app/features/splash/presentation/views/widgets/custom_container_widget.dart';

import 'custom_button.dart';

class LowerLandingSection extends StatelessWidget {
  const LowerLandingSection({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomContainerWidget(
      color: kPrimaryColor,
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(32),
        topRight: Radius.circular(32),
      ),
      width: MediaQuery.of(context).size.width,

      height: 330,

      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 23),
        child: Column(
          children: [
            SizedBox(height: 25),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Welcome',
                style: TextStyle(fontSize: 36, fontWeight: FontWeight.w900),
              ),
            ),
            SizedBox(height: 20),
            Text(
              'Kota Attack sdsdsddfdfdfdfdfdffgfd dfdfdfdfdfdfdfddfd fdf dfdffdfdfdfdfd dc cvcvcvcvcvcvc dfdfdf',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900),
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              softWrap: true,
            ),
            SizedBox(height: 42),

            Row(
              children: [
                CustomButton(
                  onTap: () {
                    GoRouter.of(context).push(AppRouter.kRegisterView);
                  },
                  width: 160,
                  height: 50,
                  text: 'Register',
                  backGroundColor: Colors.black,
                  textColor: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                SizedBox(width: 22),
                CustomButton(
                  onTap: () {
                    GoRouter.of(context).push(AppRouter.kLoginView);
                  },
                  width: 160,
                  height: 50,
                  text: 'Login',
                  backGroundColor: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

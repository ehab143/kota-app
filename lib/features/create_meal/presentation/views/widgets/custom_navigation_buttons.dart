import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:kota_app/core/utils/app_router.dart';
import 'package:kota_app/features/landing/presentation/views/widgets/custom_button.dart';
import 'package:kota_app/features/splash/presentation/views/widgets/custom_container_widget.dart';

class CustomNaviagationButtons extends StatelessWidget {
  final bool isDrinkSelected;

  const CustomNaviagationButtons({super.key, this.isDrinkSelected = false});
  @override
  Widget build(BuildContext context) {
    final String buttonText = isDrinkSelected ? 'Order' : 'Checkout';
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: [
          CustomButton(
            onTap: () {
              isDrinkSelected
                  ? showDialog(
                      context: context,
                      builder: (context) {
                        return AlertDialog(
                          title: Center(
                            child: Text('Are you sure you want to log off'),
                          ),

                          actions: [
                            CustomButton(
                              onTap: () {
                                GoRouter.of(
                                  context,
                                ).push(AppRouter.kCreateMealView);
                                //GoRouter.of(context).go(AppRouter.kOrderSummaryView);   هعملها لسه
                              },
                              text: 'Yes',
                              textColor: Colors.white,
                              backGroundColor: Colors.black,
                              width: 100,
                              height: 50,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            SizedBox(width: 20),
                            CustomButton(
                              onTap: () {
                                GoRouter.of(context).pop();
                              },
                              text: 'No',
                              backGroundColor: Colors.white,
                              width: 100,
                              height: 50,
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ],
                        );
                      },
                    )
                  : ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        backgroundColor: Colors.red,

                        content: Text('Choose your meal first!'),
                      ),
                    );
            },
            text: buttonText,
            textColor: Colors.white,
            backGroundColor: Colors.black,
            width: 180,
            height: 65,
            borderRadius: BorderRadius.circular(16),
          ),
          SizedBox(width: 30),
          CustomContainerWidget(
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.2),
                blurRadius: 9,
                spreadRadius: 1,
                offset: Offset(0, 3),
              ),
            ],
            width: 120,
            height: 60,
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            child: Row(
              children: [
                IconButton(
                  onPressed: () {},
                  icon: Icon(
                    fontWeight: FontWeight.bold,
                    Icons.remove,
                    color: Colors.black,
                  ),
                ),
                Spacer(),
                IconButton(
                  onPressed: () {},
                  icon: Icon(
                    fontWeight: FontWeight.bold,
                    Icons.add,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

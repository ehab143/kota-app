import 'package:flutter/material.dart';
import 'package:kota_app/features/splash/presentation/views/widgets/custom_container_widget.dart';

class CustomPriceWidget extends StatelessWidget {
  const CustomPriceWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 50.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Total',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
          ),
          CustomContainerWidget(
            width: 80,
            height: 40,
            color: Colors.black,
            borderRadius: BorderRadius.circular(10),
            child: TextButton(
              onPressed: () {},
              child: Text(
                'R62.00',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

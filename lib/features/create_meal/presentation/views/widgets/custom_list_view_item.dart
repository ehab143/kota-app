import 'package:flutter/material.dart';
import 'package:kota_app/constant.dart';

class CustomListViewItem extends StatelessWidget {
  const CustomListViewItem({
    super.key,
    this.isSelected = false,
    required this.imagePath,
    this.title,
  });

  final bool isSelected;
  final String imagePath;
  final String? title;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isSelected ? kPrimaryColor : Colors.white,
          width: 3,
        ),
      ),
      width: 100,

      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: 60,
              width: 80,
              child: imagePath.startsWith('http')
                  ? Image.network(
                      imagePath,
                      fit: BoxFit.cover,
                      errorBuilder: (c, e, s) =>
                          Icon(Icons.image_not_supported),
                    )
                  : Image.asset(imagePath, fit: BoxFit.contain),
            ),
            if (title != null) ...[
              SizedBox(height: 6),
              SizedBox(
                height: 20,
                width: 100,
                child: Text(
                  title!,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

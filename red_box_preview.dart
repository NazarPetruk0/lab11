import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/box_provider.dart';

class RedBoxPreview extends StatelessWidget {
  const RedBoxPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<BoxProvider>(
      builder: (context, box, child) {
        return Container(
          width: box.width,
          height: box.height,
          decoration: BoxDecoration(
            color: Colors.red,
            borderRadius: BorderRadius.only(
              topRight: Radius.circular(box.topRightRadius),
            ),
          ),
        );
      },
    );
  }
}

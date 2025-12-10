import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/box_provider.dart';

class SliderSection extends StatelessWidget {
  const SliderSection({super.key});

  @override
  Widget build(BuildContext context) {
    final box = Provider.of<BoxProvider>(context);

    return Column(
      children: [
        // Width slider
        Text("Width: ${box.width.toInt()}"),
        Slider(
          value: box.width,
          min: 50,
          max: 300,
          onChanged: (value) => box.setWidth(value),
        ),
        const SizedBox(height: 20),

        // Height slider
        Text("Height: ${box.height.toInt()}"),
        Slider(
          value: box.height,
          min: 50,
          max: 300,
          onChanged: (value) => box.setHeight(value),
        ),
        const SizedBox(height: 20),

        // Top-right radius
        Text("Top-right radius: ${box.topRightRadius.toInt()}"),
        Slider(
          value: box.topRightRadius,
          min: 0,
          max: 150,
          onChanged: (value) => box.setTopRightRadius(value),
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import '../widgets/slider_section.dart';
import '../widgets/red_box_preview.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Nazar Petruk IPZ 32/11 ")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: const [
            Expanded(child: SliderSection()),
            SizedBox(height: 20),
            RedBoxPreview(),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

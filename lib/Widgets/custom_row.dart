import 'package:area_calculator/Widgets/custom_text.dart';
import 'package:flutter/material.dart';

class CustomRow extends StatelessWidget {
  const CustomRow({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Spacer(),
        CustomText(
            text:"الاول",
            textSize:24
        ),
        Spacer(),
        CustomText(
            text:"الثاني",
            textSize:24
        ),
        Spacer(),
        CustomText(
            text:"الثالث",
            textSize:24
        ),
        Spacer(),
      ],
    );
  }
}

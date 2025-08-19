import 'package:area_calculator/Cubits/area_cubit.dart';
import 'package:area_calculator/Widgets/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void showInputDialog(BuildContext context) {
  final TextEditingController inputController = TextEditingController();

  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text("اضافة شارع"),
      content: CustomTextField(
        controller: inputController,
        onChanged: (S) {},
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context), // Cancel
          child: const Text("Cancel"),
        ),
        ElevatedButton(
          onPressed: () {
            BlocProvider.of<AreaCubit>(context).addValue(inputController.text);
            Navigator.pop(context);
          },
          child: const Text("OK"),
        ),
      ],
    ),
  );
}

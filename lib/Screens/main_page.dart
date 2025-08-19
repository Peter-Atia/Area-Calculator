import 'package:area_calculator/Cubits/area_cubit.dart';
import 'package:area_calculator/Cubits/area_states.dart';
import 'package:area_calculator/Widgets/custom_text.dart';
import 'package:area_calculator/Widgets/custom_text_field.dart';
import 'package:area_calculator/Widgets/show_dialog.dart';
import 'package:flutter/material.dart';
import 'package:area_calculator/Widgets/custom_row.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  final TextEditingController textController1 = TextEditingController();
  final TextEditingController textController2 = TextEditingController();
  final TextEditingController textController3 = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AreaCubit, AreaStates>(
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            leading: IconButton(onPressed: () {
              BlocProvider.of<AreaCubit>(context).resetApp(
                textController1: textController1,
                textController2: textController2,
                textController3: textController3,
              );
            }, icon: Icon(Icons.delete_forever)),
            centerTitle: true,
            backgroundColor: Theme.of(context).colorScheme.inversePrimary,
            title: const Text('حساب مساحة'),
          ),
          body: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              const CustomRow(),
              const SizedBox(height: 20),
              Row(
                children: [
                  const Spacer(),
                  SizedBox(
                    width: 100,
                    child: CustomTextField(
                      controller: textController1,
                      onChanged: (S) {
                        BlocProvider.of<AreaCubit>(context).firstSide =
                            double.parse(S ?? "0.0");
                      },
                    ),
                  ),
                  const Spacer(),
                  SizedBox(
                    width: 100,
                    child: CustomTextField(
                      onChanged: (S) {
                        BlocProvider.of<AreaCubit>(context).secondSide =
                            double.parse(S ?? "0.0");
                      },
                      controller: textController2,
                    ),
                  ),
                  const Spacer(),
                  SizedBox(
                    width: 100,
                    child: CustomTextField(
                      onChanged: (S) {
                        BlocProvider.of<AreaCubit>(context).thirdSide =
                            double.parse(S ?? "0.0");
                      },
                      controller: textController3,
                    ),
                  ),
                  const Spacer(),
                ],
              ),
              const SizedBox(height: 20),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Center(
                        child: Text(
                          BlocProvider.of<AreaCubit>(
                            context,
                          ).currentArea.toString(),
                          style: TextStyle(fontSize: 28),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Row(
                        children: [
                          const Spacer(),
                          Column(
                            children: [
                              const CustomText(text: "فدان", textSize: 28),
                              const SizedBox(height: 5),
                              CustomText(
                                text: BlocProvider.of<AreaCubit>(
                                  context,
                                ).fadan.toString(),
                                textSize: 28,
                              ),
                            ],
                          ),
                          const Spacer(flex: 2),
                          Column(
                            children: [
                              const CustomText(text: "قيراط", textSize: 28),
                              const SizedBox(height: 5),
                              CustomText(
                                text: BlocProvider.of<AreaCubit>(
                                  context,
                                ).qirat.toString(),
                                textSize: 28,
                              ),
                            ],
                          ),
                          const Spacer(flex: 2),
                          Column(
                            children: [
                              const CustomText(text: "سهم", textSize: 28),
                              const SizedBox(height: 5),
                              CustomText(
                                text: BlocProvider.of<AreaCubit>(
                                  context,
                                ).sahm.toString(),
                                textSize: 28,
                              ),
                            ],
                          ),
                          const Spacer(),
                        ],
                      ),
                      Center(
                        child: Column(
                          children: [
                            const SizedBox(height: 10),
                            for (
                              int index = 0;
                              index <
                                  BlocProvider.of<AreaCubit>(
                                    context,
                                  ).areasCalculatedList.length;
                              index++
                            )
                              Text(
                                "${index + 1}- ${BlocProvider.of<AreaCubit>(context).areasCalculatedList[index]}",
                                style: const TextStyle(fontSize: 16),
                              ),
                            SizedBox(
                              width: MediaQuery.of(context).size.width * 0.75,
                              child: const Divider(),
                            ),
                            Text(
                              BlocProvider.of<AreaCubit>(
                                context,
                              ).totalAreas.toString(),
                              style: const TextStyle(fontSize: 18),
                            ),
                            const SizedBox(height: 75),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          floatingActionButton: Padding(
            padding: const EdgeInsets.only(left: 25),
            child: Row(
              children: [
                FloatingActionButton(
                  onPressed: () {
                    BlocProvider.of<AreaCubit>(context).calculateArea();
                  },
                  child: const Icon(Icons.calculate),
                ),
                const SizedBox(width: 10),
                FloatingActionButton(
                  onPressed: () {
                    BlocProvider.of<AreaCubit>(context).clearScreen(
                      textController1: textController1,
                      textController2: textController2,
                      textController3: textController3,
                    );
                  },
                  child: const Icon(Icons.delete_outline),
                ),
                const SizedBox(width: 10),
                FloatingActionButton(
                  onPressed: () {
                    showInputDialog(context);
                  },
                  child: const Icon(Icons.add),
                ),
                const SizedBox(width: 10),
              ],
            ),
          ),
        );
      },
    );
  }
}

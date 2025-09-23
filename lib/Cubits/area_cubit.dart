import 'dart:math';
import 'package:area_calculator/Cubits/area_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AreaCubit extends Cubit<AreaStates> {
  AreaCubit() : super(AreaInitState());
  double currentArea = 0;
  double totalAreas = 0;
  List<double> areasCalculatedList = [];

  double firstSide = 0, secondSide = 0, thirdSide = 0;
  int fadan = 0, qirat = 0;
  double sahm = 0;

  calculateArea() {
    emit(AreaProcessingState());
    if (firstSide != 0 && secondSide != 0 && thirdSide != 0) {
      _calculateTriangleArea(
        firstSide: firstSide,
        secondSide: secondSide,
        thirdSide: thirdSide,
      );
    }
    if (currentArea == 0) {
      return;
    }
    if (!(currentArea.isInfinite || currentArea.isNaN)) {
      areasCalculatedList.add(currentArea);
      totalAreas += currentArea;
      totalAreas = double.parse(totalAreas.toStringAsFixed(2));
    }
    _calculateChunks();
    emit(AreaSuccessState());
  }

  void _calculateTriangleArea({
    required firstSide,
    required secondSide,
    required thirdSide,
  }) {
    double sime = (firstSide + secondSide + thirdSide) / 2;
    currentArea = sqrt(
      sime * (sime - firstSide) * (sime - secondSide) * (sime - thirdSide),
    );
    currentArea = double.parse(currentArea.toStringAsFixed(2));
  }

  void _calculateChunks() {
    double tempCurrentArea = totalAreas;
    fadan = tempCurrentArea ~/ 4200;
    tempCurrentArea %= 4200;
    qirat = tempCurrentArea ~/ 175;
    tempCurrentArea %= 175;
    sahm = tempCurrentArea / 7.29;
    sahm = double.parse(sahm.toStringAsFixed(1));
  }

  void clearScreen({
    required TextEditingController textController1,
    required TextEditingController textController2,
    required TextEditingController textController3,
  }) {
    emit(AreaProcessingState());
    textController1.clear();
    textController2.clear();
    textController3.clear();
    currentArea = 0;
    firstSide = 0;
    secondSide = 0;
    thirdSide = 0;
    emit(AreaSuccessState());
  }

  void resetApp({
    required TextEditingController textController1,
    required TextEditingController textController2,
    required TextEditingController textController3,
  }) {
    emit(AreaProcessingState());
    textController1.clear();
    textController2.clear();
    textController3.clear();
    currentArea = 0;
    totalAreas = 0;
    areasCalculatedList.clear();
    _calculateChunks();
    emit(AreaSuccessState());
  }

  void addValue(String value) {
    emit(AreaProcessingState());
    areasCalculatedList.add(double.parse(value));
    totalAreas += double.parse(value);
    _calculateChunks();
    emit(AreaSuccessState());
  }
}

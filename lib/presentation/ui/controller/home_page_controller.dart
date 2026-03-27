

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomePageController extends GetxController {
  double _result = 0.0;

  double get result => _result;
  String _condition = '';
  Color _indexcolor = Colors.green;

  Color get indexColors => _indexcolor;

  String get condition => _condition;

  void getCalculateBMI({
    required double weight,
    required double feet,
    required double inch,
  }) {
    double heightInMeter = ((feet * 12) + inch) * 0.0254;
    _result = weight / (heightInMeter * heightInMeter);
    getCondition();
    update();
  }

  void getCondition() {
    if (_result < 19) {
      _condition = 'Underweight';
      _indexcolor = Colors.lightBlueAccent;
    } else if (_result >= 19 && _result < 25) {
      _condition = 'Normal';
      _indexcolor = Colors.green;
    } else if (result >= 25 && result < 30) {
      _condition = 'Overweight';
      _indexcolor = Colors.yellow;
    } else if (result >= 30 && result < 40) {
      _condition = 'Obese';
      _indexcolor = Colors.redAccent;
    } else {
      _condition = 'Extreme Obese';
      _indexcolor = Colors.red;
    }
  }
}

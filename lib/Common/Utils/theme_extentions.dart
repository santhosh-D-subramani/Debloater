import 'package:flutter/material.dart';

extension ThemeExtentions on BuildContext{

  TextTheme get textTheme => Theme.of(this).textTheme;
}
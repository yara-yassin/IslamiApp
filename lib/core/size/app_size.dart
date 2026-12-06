import 'package:flutter/material.dart';

// class AppSize {
//   static double getHeight(BuildContext context) =>
//       MediaQuery.of(context).size.height;
//
//   static double getWidth(BuildContext context) =>
//       MediaQuery.of(context).size.width;
// }

extension SizeConfig on BuildContext {
  double get width => MediaQuery.of(this).size.width;

  double get height => MediaQuery.of(this).size.height;
}

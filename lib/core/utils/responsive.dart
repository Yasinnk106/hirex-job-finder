import 'package:flutter/material.dart';

class Responsive {
  static bool isPhone(BuildContext context) => MediaQuery.sizeOf(context).width < 600;
  static bool isTablet(BuildContext context) => MediaQuery.sizeOf(context).width >= 600;

  static double horizontalPadding(BuildContext context) {
    return isTablet(context) ? 28 : 16;
  }
}

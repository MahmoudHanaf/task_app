import 'package:flutter/material.dart';

import 'hex_color.dart';

class AppColors {
  static final Color primary = HexColor(
    "#061c46",
  ); //HexColor('#FF5100'); //#2f90e7
  static const Color secondaryPrimary = Colors.teal; //#2f90e7
  static Color secend = HexColor('#FFDDDE');
  static Color hint = Colors.grey;
  static Color secondColor = HexColor('#FACE4C');
  static Color defaultColor = Colors.white;
  static Color blackColor = Colors.black;
  static Color background = Colors.grey.shade50;
  static Color containerColor = HexColor('EBEBEB');
  static Color grey = Colors.grey;
  static Color scoreColor = Colors.deepOrange;
  static Color red = HexColor("#f60203");

  static const Color white = Colors.white;
  static Color lightgreyColor = Colors.grey.shade50;
  static Color greenColor = Colors.green;

  // dark mode colors
  static final Color backgroundDarkMode = HexColor('#121212'); //#2f90e7
  static final Color secondaryPrimaryDarkMode = HexColor('#1E1E1E');
  static final Color textDarkMode = HexColor('#B0B0B0');
  //#2
}

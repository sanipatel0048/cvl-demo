import 'package:flutter/material.dart';

import '../../constants/colors.dart';
import '../../constants/sizes.dart';

class LAppBarTheme {
  LAppBarTheme._();

  static const lightAppBarTheme = AppBarTheme(
    elevation: 0,
    centerTitle: false,
    scrolledUnderElevation: 0,
    backgroundColor: Colors.white,
    surfaceTintColor: Colors.white,
    iconTheme: IconThemeData(color: LColors.iconPrimary, size: Sizes.iconMd),
    actionsIconTheme: IconThemeData(
      color: LColors.iconPrimary,
      size: Sizes.iconMd,
    ),
    titleTextStyle: TextStyle(
      fontSize: 18.0,
      fontWeight: FontWeight.w600,
      color: LColors.black,
      fontFamily: 'Urbanist',
    ),
  );
  static const darkAppBarTheme = AppBarTheme(
    elevation: 0,
    centerTitle: false,
    scrolledUnderElevation: 0,
    backgroundColor: LColors.dark,
    surfaceTintColor: LColors.dark,
    iconTheme: IconThemeData(color: LColors.black, size: Sizes.iconMd),
    actionsIconTheme: IconThemeData(color: LColors.white, size: Sizes.iconMd),
    titleTextStyle: TextStyle(
      fontSize: 18.0,
      fontWeight: FontWeight.w600,
      color: LColors.white,
      fontFamily: 'Urbanist',
    ),
  );
}

import 'package:flutter/material.dart';

import '../../constants/colors.dart';

class LChipTheme {
  LChipTheme._();

  static ChipThemeData lightChipTheme = ChipThemeData(
    checkmarkColor: LColors.white,
    selectedColor: LColors.primary,
    disabledColor: LColors.grey.withAlpha(4),
    padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 12),
    labelStyle: const TextStyle(color: LColors.black, fontFamily: 'Urbanist'),
  );

  static ChipThemeData darkChipTheme = const ChipThemeData(
    checkmarkColor: LColors.white,
    selectedColor: LColors.primary,
    disabledColor: LColors.darkerGrey,
    padding: EdgeInsets.symmetric(horizontal: 12.0, vertical: 12),
    labelStyle: TextStyle(color: LColors.white, fontFamily: 'Urbanist'),
  );
}

import 'package:cvl/utils/theme/widget_themes/appbar_theme.dart';
import 'package:cvl/utils/theme/widget_themes/bottom_sheet_theme.dart';
import 'package:cvl/utils/theme/widget_themes/checkbox_theme.dart';
import 'package:cvl/utils/theme/widget_themes/chip_theme.dart';
import 'package:cvl/utils/theme/widget_themes/elevated_button_theme.dart';
import 'package:cvl/utils/theme/widget_themes/outlined_button_theme.dart';
import 'package:cvl/utils/theme/widget_themes/text_field_theme.dart';
import 'package:cvl/utils/theme/widget_themes/text_theme.dart';
import 'package:flutter/material.dart';

import '../constants/colors.dart';

class AppTheme {
  AppTheme._();

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    fontFamily: 'Urbanist',
    disabledColor: LColors.grey,
    brightness: Brightness.light,
    primaryColor: LColors.primary,
    textTheme: LTextTheme.lightTextTheme,
    chipTheme: LChipTheme.lightChipTheme,
    appBarTheme: LAppBarTheme.lightAppBarTheme,
    checkboxTheme: LCheckboxTheme.lightCheckboxTheme,
    scaffoldBackgroundColor: LColors.primaryBackground,
    bottomSheetTheme: LBottomSheetTheme.lightBottomSheetTheme,
    elevatedButtonTheme: LElevatedButtonTheme.lightElevatedButtonTheme,
    outlinedButtonTheme: LOutlinedButtonTheme.lightOutlinedButtonTheme,
    inputDecorationTheme: LTextFormFieldTheme.lightInputDecorationTheme,
  );

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    fontFamily: 'Urbanist',
    disabledColor: LColors.grey,
    brightness: Brightness.dark,
    primaryColor: LColors.primary,
    textTheme: LTextTheme.darkTextTheme,
    chipTheme: LChipTheme.darkChipTheme,
    appBarTheme: LAppBarTheme.darkAppBarTheme,
    checkboxTheme: LCheckboxTheme.darkCheckboxTheme,
    scaffoldBackgroundColor: LColors.primary.withAlpha(1),
    bottomSheetTheme: LBottomSheetTheme.darkBottomSheetTheme,
    elevatedButtonTheme: LElevatedButtonTheme.darkElevatedButtonTheme,
    outlinedButtonTheme: LOutlinedButtonTheme.darkOutlinedButtonTheme,
    inputDecorationTheme: LTextFormFieldTheme.darkInputDecorationTheme,
  );
}

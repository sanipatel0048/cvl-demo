import 'package:flutter/material.dart';

import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../styles/spacing_styles.dart';
import '../widgets/login_form.dart';
import '../widgets/login_header.dart';


class LoginDesktopTablet extends StatelessWidget {
  const LoginDesktopTablet({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: 550,
        child: SingleChildScrollView(
          child: Container(
            padding: SpacingStyles.paddingWithAppBarHeight,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(Sizes.cardRadiusLg),
              color: LColors.white,
            ),
            child: Column(children: [LoginHeader(), LoginForm()]),
          ),
        ),
      ),
    );
  }
}

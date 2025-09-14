import 'package:flutter/material.dart';

import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../styles/spacing_styles.dart';
import '../widgets/login_form.dart';
import '../widgets/login_header.dart';

class LoginMobile extends StatelessWidget {
  const LoginMobile({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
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
    );
  }
}

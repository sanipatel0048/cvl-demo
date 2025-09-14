import 'package:cvl/common/widgets/login_signup/screens_login/responsive_screens/login_desktop_tablet.dart';
import 'package:cvl/common/widgets/login_signup/screens_login/responsive_screens/login_mobile.dart';
import 'package:flutter/material.dart';

import '../../layouts/templates/site_template.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    return SiteTemplate(
      useLayout: false,
      desktop: LoginDesktopTablet(),
      mobile: LoginMobile(),
      title: '',
    );
  }
}

import 'package:flutter/material.dart';

import '../../../utils/constants/sizes.dart';

class ResponsiveWidget extends StatelessWidget {
  const ResponsiveWidget({
    super.key,
    required this.desktop,
    required this.tablet,
    required this.mobile,
  });

  final Widget desktop;
  final Widget tablet;
  final Widget mobile;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth >= Sizes.desktopScreenSize) {
          return desktop;
        } else if (constraints.maxWidth >= Sizes.tabletScreenSize &&
            constraints.maxWidth < Sizes.desktopScreenSize) {
          return tablet;
        } else {
          return mobile;
        }
      },
    );
  }
}

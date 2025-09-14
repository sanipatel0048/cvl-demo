import 'package:flutter/material.dart';

import '../../responsive/responsive_widget.dart';
import '../../responsive/screens/desktop_layout.dart';
import '../../responsive/screens/mobile_layout.dart';
import '../../responsive/screens/tablet_layout.dart';

class SiteTemplate extends StatelessWidget {
  const SiteTemplate({
    super.key,
    this.desktop,
    this.tablet,
    this.mobile,
    this.useLayout = true,
    this.showBackButton = false,
    required this.title,
  });

  final Widget? desktop;
  final Widget? tablet;
  final Widget? mobile;
  final String title;

  final bool? showBackButton;


  final bool useLayout;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ResponsiveWidget(
        desktop:
            useLayout
                ? DesktopLayout(body: desktop, title: title,showBackButton: showBackButton)
                : desktop ?? Container(),
        tablet:
            useLayout
                ? TabletLayout(title: title, body: tablet ?? desktop,showBackButton: showBackButton)
                : tablet ?? desktop ?? Container(),
        mobile:
            useLayout
                ? MobileLayout(title: title, body: mobile ?? desktop,showBackButton: showBackButton)
                : mobile ?? desktop ?? Container(),
      ),
    );
  }
}

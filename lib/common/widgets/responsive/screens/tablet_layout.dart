import 'package:flutter/material.dart';

import '../../layouts/headers/header.dart';
import '../../layouts/sidebars/sidebar.dart';

class TabletLayout extends StatelessWidget {
  TabletLayout({super.key, this.body, required this.title, this.showBackButton = false});

  final Widget? body;
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey();
  final String title;

  final bool? showBackButton;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldKey,
      drawer: const Sidebar(),
      appBar: Header(title: title, scaffoldKey: scaffoldKey,showBackButton: showBackButton),
      body: body ?? const SizedBox(),
    );
  }
}

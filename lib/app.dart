import 'package:cvl/routes/router.dart';
import 'package:cvl/utils/constants/text_strings.dart';
import 'package:cvl/utils/device/web_material_scroll.dart';
import 'package:cvl/utils/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get.dart';

import 'bindings/general_bindings.dart';
import 'common/widgets/layouts/sidebars/sidebar_controller.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    final sidebarController = Get.put(SidebarController());

    router.routerDelegate.addListener(() {
      final currentRoute = router.routerDelegate.currentConfiguration.fullPath;
      sidebarController.changeActiveItem(currentRoute);
    });
    return GetMaterialApp.router(
      title: Texts.appName,
      themeMode: ThemeMode.light,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      debugShowCheckedModeBanner: false,
      scrollBehavior: MyCustomScrollBehavior(),
      initialBinding: GeneralBindings(),
      routerDelegate: router.routerDelegate,
      routeInformationParser: router.routeInformationParser,
      routeInformationProvider: router.routeInformationProvider,
      enableLog: true,
      locale: Locale('en', 'IN'),
      supportedLocales: [
        Locale('en', 'IN'),
        Locale('en', 'GB'),
        Locale('en', 'US'),
      ],
      localizationsDelegates: [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
    );
  }
}

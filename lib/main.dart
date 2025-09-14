import 'package:flutter/material.dart';
import 'package:flutter_web_plugins/flutter_web_plugins.dart';
import 'package:get_storage/get_storage.dart';

import 'app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  //Initialize GetX Local Storage
  await GetStorage.init();

  //Remove # sign from URL
  usePathUrlStrategy();

  runApp(const App());
}

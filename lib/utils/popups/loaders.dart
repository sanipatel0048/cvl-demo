import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../routes/router.dart';
import '../constants/colors.dart';

class Loaders {
  static hideSnackBar() {
    if (navigatorKey.currentContext != null) {
      ScaffoldMessenger.of(navigatorKey.currentContext!).hideCurrentSnackBar();
    }
  }

  static customToast({required String message}) {
    if (navigatorKey.currentContext != null) {
      ScaffoldMessenger.of(navigatorKey.currentContext!).showSnackBar(
        SnackBar(content: Text(message), duration: const Duration(seconds: 3)),
      );
    }
  }

  static successSnackBar({required String title, String message = ''}) {
    if (navigatorKey.currentContext != null) {
      ScaffoldMessenger.of(navigatorKey.currentContext!).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(Iconsax.check, color: LColors.white),
              const SizedBox(width: 10),
              Expanded(child: Text("$title\n$message")),
            ],
          ),
          backgroundColor: LColors.success,
          duration: const Duration(seconds: 3),
          margin: const EdgeInsets.all(10),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  static errorSnackBar({required String title, String message = ''}) {
    if (navigatorKey.currentContext != null) {
      ScaffoldMessenger.of(navigatorKey.currentContext!).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(Iconsax.warning_2, color: LColors.white),
              const SizedBox(width: 10),
              Expanded(child: Text("$title\n$message")),
            ],
          ),
          backgroundColor: LColors.error,
          duration: const Duration(seconds: 3),
          margin: const EdgeInsets.all(10),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  static warningSnackBar({required String title, String message = ''}) {
    if (navigatorKey.currentContext != null) {
      ScaffoldMessenger.of(navigatorKey.currentContext!).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(Iconsax.warning_2, color: LColors.white),
              const SizedBox(width: 10),
              Expanded(child: Text("$title\n$message")),
            ],
          ),
          backgroundColor: LColors.warning,
          duration: const Duration(seconds: 3),
          margin: const EdgeInsets.all(10),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }
}



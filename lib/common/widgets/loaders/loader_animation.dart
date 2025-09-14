import 'package:flutter/material.dart';

import '../../../utils/constants/image_strings.dart';
import '../../../utils/device/device_utility.dart';
import 'animation_loader.dart';

/// A circular loader widget with customizable foreground and background colors.
class LoaderAnimation extends StatelessWidget {
  const LoaderAnimation({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: AnimationLoaderWidget(
        text: 'Loading...',
        animation: Images.loadingJuggleAnimation,
        height: 150,
        width: DeviceUtils.getScreenWidth(context),
      ),
    );
  }
}

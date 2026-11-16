import 'package:flutter/material.dart';
import 'package:remixicon/remixicon.dart';
import 'package:wedding/core/config/environment_config.dart';

class AppLogo extends StatelessWidget {
  const AppLogo({super.key, this.width = 120});
  final double width;

  @override
  Widget build(BuildContext context) {
    return Image.network(
      EnvironmentConfig.current.logoUrl,
      width: width,
      fit: BoxFit.contain,
      loadingBuilder: (context, child, progress) => progress == null
          ? child
          : SizedBox(
              width: width,
              height: width,
              child: const Center(child: CircularProgressIndicator()),
            ),
      errorBuilder: (context, error, stack) =>
          Icon(RemixIcons.poker_hearts_fill, size: width * 0.5),
    );
  }
}

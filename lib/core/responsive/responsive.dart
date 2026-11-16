import 'package:flutter/widgets.dart';

enum ScreenType { watch, mobile, tablet, desktop }

class Breakpoints {
  Breakpoints._();

  static const double mobile = 300; // >= 300 is mobile, below is watch
  static const double tablet = 600; // >= 600 is tablet
  static const double desktop = 1024; // >= 1024 is desktop
}

class Responsive {
  Responsive._();

  static ScreenType typeOf(double width) {
    if (width >= Breakpoints.desktop) return ScreenType.desktop;
    if (width >= Breakpoints.tablet) return ScreenType.tablet;
    if (width >= Breakpoints.mobile) return ScreenType.mobile;
    return ScreenType.watch;
  }
}

extension ResponsiveX on BuildContext {
  double get screenWidth => MediaQuery.sizeOf(this).width;
  double get screenHeight => MediaQuery.sizeOf(this).height;

  ScreenType get screenType => Responsive.typeOf(screenWidth);
  bool get isWatch => screenType == ScreenType.watch;
  bool get isMobile => screenType == ScreenType.mobile;
  // Named isTabletScreen to avoid clashing with GetX's context.isTablet
  bool get isTabletScreen => screenType == ScreenType.tablet;
  bool get isDesktop => screenType == ScreenType.desktop;

  T responsive<T>({T? watch, required T mobile, T? tablet, T? desktop}) {
    switch (screenType) {
      case ScreenType.desktop:
        return desktop ?? tablet ?? mobile;
      case ScreenType.tablet:
        return tablet ?? mobile;
      case ScreenType.mobile:
        return mobile;
      case ScreenType.watch:
        return watch ?? mobile;
    }
  }

  double get pagePadding =>
      responsive(watch: 8.0, mobile: 16.0, tablet: 24.0, desktop: 32.0);

  double get maxContentWidth => responsive(
        watch: double.infinity,
        mobile: double.infinity,
        tablet: 720.0,
        desktop: 960.0,
      );
}

class ResponsiveCenter extends StatelessWidget {
  const ResponsiveCenter({super.key, required this.child, this.maxWidth});

  final Widget child;
  final double? maxWidth;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints:
            BoxConstraints(maxWidth: maxWidth ?? context.maxContentWidth),
        child: child,
      ),
    );
  }
}

class ResponsiveLayout extends StatelessWidget {
  const ResponsiveLayout({
    super.key,
    required this.mobile,
    this.watch,
    this.tablet,
    this.desktop,
  });

  final Widget mobile;
  final Widget? watch;
  final Widget? tablet;
  final Widget? desktop;

  @override
  Widget build(BuildContext context) => context.responsive(
        watch: watch,
        mobile: mobile,
        tablet: tablet,
        desktop: desktop,
      );
}

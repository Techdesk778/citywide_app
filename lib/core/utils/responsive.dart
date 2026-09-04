import 'package:flutter/material.dart';

class Responsive {
  final BuildContext context;

  Responsive(this.context);

  static Responsive of(BuildContext context) => Responsive(context);

  double get width => MediaQuery.of(context).size.width;
  double get height => MediaQuery.of(context).size.height;

  bool get isMobile => width < 600;
  bool get isTablet => width >= 600 && width < 1200;
  bool get isDesktop => width >= 1200;

  /// Returns a value based on the screen width percentage.
  double setWidth(double percent) => width * (percent / 100);

  /// Returns a value based on the screen height percentage.
  double setHeight(double percent) => height * (percent / 100);

  /// Adaptive font size.
  double setFontSize(double size) {
    if (isDesktop) return size * 1.5;
    if (isTablet) return size * 1.25;
    return size;
  }

  /// Adaptive spacing.
  double setSpacing(double spacing) {
    if (isDesktop) return spacing * 2.0;
    if (isTablet) return spacing * 1.5;
    return spacing;
  }

  /// Maximum content width for larger screens.
  double get maxContentWidth => 500.0;
}
